# Розумний дім

Лабораторні роботи з дисципліни «Розроблення мобільних додатків».
Студент: Рудик Андрій, КБ-410.

## Лабораторна робота №4

Додано збереження сесії, підтвердження виходу й банер відсутності мережі. MqttService отримує температуру через broker.hivemq.com:1883 з топіка iot_lab_flutter/home/temperature. Python-симулятор надсилає дані кожні дві секунди. Список пристроїв зберігається локально.

[Методичні вказівки](https://github.com/Berezhnyj/mobile-app-development-labs/tree/lab-04).

## Скриншоти зі звіту

- [Вивід MQTT-симулятора](screenshots/lab-04/mqtt-publisher.png)
- [Температура MQTT](screenshots/lab-04/mqtt-temperature.png)
- [Відновлення сесії](screenshots/lab-04/session-after-restart.png)
- [Підтвердження виходу](screenshots/lab-04/logout.png)
- [Банер відсутності мережі](screenshots/lab-04/offline.png)
- [Відновлення мережі](screenshots/lab-04/network-restored.png)

Знімки зроблено зі спільної збірки лабораторних 4–5. Вони показують MQTT, сесію та мережеві стани.

## Запуск

```sh
flutter pub get
flutter run
```

Запустіть симулятор температури в окремому терміналі.

```sh
python -m pip install paho-mqtt
python tools/mqtt_simulator.py
```
