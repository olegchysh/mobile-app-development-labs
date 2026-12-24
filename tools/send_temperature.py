import random
import time

import paho.mqtt.client as mqtt

BROKER = 'broker.hivemq.com'
TOPIC = 'kb403/greenhouse/temperature'

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
client.connect(BROKER, 1883)
client.loop_start()

while True:
    temperature = round(random.uniform(20, 30), 1)
    client.publish(TOPIC, temperature)
    print(TOPIC, temperature, flush=True)
    time.sleep(3)
