# Розумний дім

Лабораторні роботи з дисципліни «Розроблення мобільних додатків».
Студент: Рудик Андрій, КБ-410.

## Лабораторна робота №6

Стан авторизації, пристроїв, мережі й датчика перенесено до Cubit. GetIt реєструє репозиторії та сервіси в точці входу. Натискання перемикача на картці викликає DevicesCubit, який оновлює пристрій через DeviceRepository. BlocBuilder оновлює список.

[Методичні вказівки](https://github.com/Berezhnyj/mobile-app-development-labs/tree/lab-06).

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
