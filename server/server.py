import hmac
import json
import os
import sqlite3
import uuid
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

from security import FOLDER, create_token, hash_password, read_token

DB = os.path.join(FOLDER, 'greenhouse.db')


def connect():
    db = sqlite3.connect(DB)
    db.row_factory = sqlite3.Row
    return db


def create_tables():
    with connect() as db:
        db.execute('CREATE TABLE IF NOT EXISTS users'
                   ' (email TEXT PRIMARY KEY, name TEXT, salt BLOB, password BLOB)')
        db.execute('CREATE TABLE IF NOT EXISTS devices'
                   ' (id TEXT PRIMARY KEY, email TEXT, name TEXT, is_on INTEGER)')


def device_json(row):
    return {'id': row['id'], 'name': row['name'], 'isOn': bool(row['is_on'])}


class Handler(BaseHTTPRequestHandler):
    def reply(self, status, data=None):
        body = json.dumps(data if data is not None else {}).encode()
        self.send_response(status)
        self.send_header('Content-Type', 'application/json')
        self.send_header('Content-Length', str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def read_body(self):
        length = int(self.headers.get('Content-Length', 0))
        return json.loads(self.rfile.read(length) or b'{}')

    def handle_request(self):
        try:
            if self.path in ('/register', '/login'):
                self.handle_auth()
            else:
                self.handle_devices()
        except (ValueError, KeyError, TypeError, AttributeError):
            self.reply(400, {'message': 'Неправильний запит'})

    do_GET = do_POST = do_PUT = do_DELETE = handle_request

    def handle_auth(self):
        if self.command != 'POST':
            self.reply(405, {'message': 'Метод не підтримується'})
            return
        data = self.read_body()
        email, password = data['email'], data['password']
        with connect() as db:
            user = db.execute('SELECT * FROM users WHERE email = ?',
                              (email,)).fetchone()
            if self.path == '/register':
                if user:
                    self.reply(409, {'message': 'Така пошта вже зареєстрована'})
                    return
                salt = os.urandom(16)
                db.execute('INSERT INTO users VALUES (?, ?, ?, ?)',
                           (email, data['name'], salt,
                            hash_password(password, salt)))
                for name in ('Полив', 'Вентиляція'):
                    db.execute('INSERT INTO devices VALUES (?, ?, ?, 0)',
                               (str(uuid.uuid4()), email, name))
                name, status = data['name'], 201
            else:
                if not user or not hmac.compare_digest(
                        hash_password(password, user['salt']),
                        user['password']):
                    self.reply(401, {'message': 'Неправильна пошта або пароль'})
                    return
                name, status = user['name'], 200
        self.reply(status, {'token': create_token(email),
                            'user': {'name': name, 'email': email}})

    def handle_devices(self):
        token = self.headers.get('Authorization', '').removeprefix('Bearer ')
        email = read_token(token)
        if not email:
            self.reply(401, {'message': 'Увійдіть ще раз'})
            return

        parts = self.path.strip('/').split('/')
        if parts[0] != 'devices' or len(parts) > 2:
            self.reply(404, {'message': 'Не знайдено'})
            return

        with connect() as db:
            if len(parts) == 1 and self.command == 'GET':
                rows = db.execute('SELECT * FROM devices WHERE email = ?'
                                  ' ORDER BY rowid', (email,))
                self.reply(200, [device_json(row) for row in rows])
            elif len(parts) == 1 and self.command == 'POST':
                name = self.read_body()['name']
                device_id = str(uuid.uuid4())
                db.execute('INSERT INTO devices VALUES (?, ?, ?, 0)',
                           (device_id, email, name))
                self.reply(201, {'id': device_id, 'name': name, 'isOn': False})
            elif len(parts) == 2 and self.command in ('PUT', 'DELETE'):
                self.change_device(db, email, parts[1])
            else:
                self.reply(405, {'message': 'Метод не підтримується'})

    def change_device(self, db, email, device_id):
        if self.command == 'PUT':
            data = self.read_body()
            cursor = db.execute(
                'UPDATE devices SET name = ?, is_on = ? WHERE id = ? AND email = ?',
                (data['name'], int(data['isOn']), device_id, email))
        else:
            cursor = db.execute('DELETE FROM devices WHERE id = ? AND email = ?',
                                (device_id, email))
        if cursor.rowcount == 0:
            self.reply(404, {'message': 'Пристрій не знайдено'})
        else:
            self.reply(200)


if __name__ == '__main__':
    create_tables()
    print('http://localhost:8000', flush=True)
    ThreadingHTTPServer(('0.0.0.0', 8000), Handler).serve_forever()
