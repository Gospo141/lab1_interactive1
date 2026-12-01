import 'dart:async';
import 'dart:convert';

import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';
import 'package:smart_home/config.dart';
import 'package:smart_home/domain/app_exception.dart';

// Сервіс роботи з MQTT: підключення, підписка, декодування повідомлень
class MqttService {
  MqttServerClient? _client;
  StreamSubscription<List<MqttReceivedMessage<MqttMessage>>>? _subscription;
  final StreamController<String> _controller =
      StreamController<String>.broadcast();

  // Потік вже декодованих значень (наприклад, "23.5")
  Stream<String> get messages => _controller.stream;

  Future<void> connect() async {
    if (_client?.connectionStatus?.state == MqttConnectionState.connected) {
      return;
    }

    final clientId = 'flutter_${DateTime.now().millisecondsSinceEpoch}';
    final client = MqttServerClient(AppConfig.mqttBroker, clientId);
    client.port = 1883;
    client.keepAlivePeriod = 30;
    client.autoReconnect = true;
    client.logging(on: false);
    client.connectionMessage = MqttConnectMessage()
        .withClientIdentifier(clientId)
        .startClean();

    try {
      await client.connect();
    } catch (_) {
      client.disconnect();
      throw const AppException('Не вдалося підключитися до MQTT-брокера');
    }
    if (client.connectionStatus?.state != MqttConnectionState.connected) {
      client.disconnect();
      throw const AppException('Не вдалося підключитися до MQTT-брокера');
    }

    _client = client;
    client.subscribe(AppConfig.mqttTopic, MqttQos.atMostOnce);
    await _subscription?.cancel();
    _subscription = client.updates?.listen(_onMessages);
  }

  void _onMessages(List<MqttReceivedMessage<MqttMessage>> events) {
    final message = events.first.payload as MqttPublishMessage;
    final raw = MqttPublishPayload.bytesToStringAsString(
      message.payload.message,
    );
    _controller.add(_decode(raw));
  }

  // Підтримує і просте число "23.5", і JSON {"temperature": 23.5}
  String _decode(String raw) {
    try {
      final data = jsonDecode(raw);
      if (data is Map<String, dynamic> && data['temperature'] != null) {
        return data['temperature'].toString();
      }
    } catch (_) {}
    return raw.trim();
  }

  void disconnect() {
    _subscription?.cancel();
    _subscription = null;
    _client?.disconnect();
    _client = null;
  }
}
