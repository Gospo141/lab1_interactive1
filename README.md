# Розумний дім

Лабораторні роботи з дисципліни «Розроблення мобільних додатків».
Студент: Рудик Андрій, КБ-410.

## Лабораторна робота №5

Додано REST CRUD ресурсу devices у MockAPI через пакет http. FutureBuilder показує завантаження, результат або помилку з кнопкою повтору. CachedDeviceRepository зберігає останній успішний список у SharedPreferences й читає кеш при помилці мережевого запиту. MockAPI надає простий REST-ресурс без інтеграції Firebase.

[Методичні вказівки](https://github.com/Berezhnyj/mobile-app-development-labs/tree/lab-05).

## Скриншоти зі звіту

- [Схема MockAPI](screenshots/lab-05/mockapi-schema.png)
- [Завантаження](screenshots/lab-05/loading.png)
- [Додавання пристрою](screenshots/lab-05/create-device.png)
- [Оновлений список](screenshots/lab-05/updated-list.png)
- [Помилка з кнопкою повтору](screenshots/lab-05/retry.png)
- [Список з кешу без мережі](screenshots/lab-05/offline-cache.png)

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
