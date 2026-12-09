class AppConfig {
  static const String apiBaseUrl = String.fromEnvironment('MOCK_API_URL');

  static const String mqttBroker = 'broker.hivemq.com';

  static const String mqttTopic = 'iot_lab_flutter/home/temperature';
}
