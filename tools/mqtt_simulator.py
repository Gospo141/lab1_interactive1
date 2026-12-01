"""Симулятор датчика температури для Лаб. 4.

Встановлення:  pip install paho-mqtt
Запуск:        python mqtt_simulator.py
Топік має збігатися з AppConfig.mqttTopic у lib/config.dart
"""
import json
import random
import time

import paho.mqtt.client as mqtt

BROKER = "broker.hivemq.com"
PORT = 1883
TOPIC = "iot_lab_flutter/home/temperature"

try:
    client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)  # paho-mqtt 2.x
except AttributeError:
    client = mqtt.Client()  # paho-mqtt 1.x

client.connect(BROKER, PORT, 60)
client.loop_start()

print(f"Публікую у топік {TOPIC}. Зупинка: Ctrl+C")
while True:
    temperature = round(random.uniform(18.0, 28.0), 1)
    client.publish(TOPIC, json.dumps({"temperature": temperature}))
    print("Відправлено:", temperature)
    time.sleep(2)
