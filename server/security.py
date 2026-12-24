import base64
import hashlib
import hmac
import json
import os
import time

FOLDER = os.path.dirname(os.path.abspath(__file__))
SECRET_FILE = os.path.join(FOLDER, 'secret.key')
TOKEN_LIFETIME = 7 * 24 * 3600


def load_secret():
    if not os.path.exists(SECRET_FILE):
        with open(SECRET_FILE, 'wb') as file:
            file.write(os.urandom(32))
    with open(SECRET_FILE, 'rb') as file:
        return file.read()


SECRET = load_secret()


def hash_password(password, salt):
    return hashlib.pbkdf2_hmac('sha256', password.encode(), salt, 200_000)


def encode(data):
    return base64.urlsafe_b64encode(data).rstrip(b'=').decode()


def decode(text):
    return base64.urlsafe_b64decode(text + '=' * (-len(text) % 4))


def sign(text):
    return encode(hmac.new(SECRET, text.encode(), hashlib.sha256).digest())


def create_token(email):
    header = encode(json.dumps({'alg': 'HS256', 'typ': 'JWT'}).encode())
    payload = {'sub': email, 'exp': int(time.time()) + TOKEN_LIFETIME}
    body = header + '.' + encode(json.dumps(payload).encode())
    return body + '.' + sign(body)


def read_token(token):
    try:
        body, signature = token.rsplit('.', 1)
        if not hmac.compare_digest(sign(body), signature):
            return None
        payload = json.loads(decode(body.split('.')[1]))
        return payload['sub'] if payload['exp'] > time.time() else None
    except (ValueError, KeyError, IndexError):
        return None
