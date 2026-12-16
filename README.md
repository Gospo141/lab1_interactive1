# Розумний дім

Лабораторні роботи з дисципліни «Розроблення мобільних додатків».
Студент: Рудик Андрій, КБ-410.

## Лабораторна робота №7

Довге натискання на аватар у профілі викликає Dart API плагіна ліхтарика. Нативний код і MethodChannel розміщено в окремому Flutter-плагіні, підключеному через Git. Застосунок показує повідомлення для непідтримуваної платформи або пристрою без спалаху.

[Методичні вказівки](https://github.com/Berezhnyj/mobile-app-development-labs/tree/lab-07).

## Запуск

```sh
flutter pub get
flutter run --dart-define=MOCK_API_URL=https://YOUR_ID.mockapi.io
```

Запустіть симулятор температури в окремому терміналі.

```sh
python -m pip install paho-mqtt
python tools/mqtt_simulator.py
```

Перед запуском підставте базову адресу свого проєкту MockAPI з ресурсом devices.

Для `flutter pub get` потрібен доступ до [приватного репозиторію плагіна](https://github.com/Gospo141/my_flashlight_plugin).
