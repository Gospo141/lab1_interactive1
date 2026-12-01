import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:smart_home/injection.dart';
import 'package:smart_home/services/mqtt_service.dart';
import 'package:smart_home/services/network_service.dart';
import 'package:smart_home/shared/widgets/sensor_card.dart';

// Картка з температурою, яка оновлюється даними з MQTT
class SensorTile extends StatefulWidget {
  const SensorTile({super.key});

  @override
  State<SensorTile> createState() => _SensorTileState();
}

class _SensorTileState extends State<SensorTile> {
  final MqttService _mqtt = sl<MqttService>();
  final NetworkService _network = sl<NetworkService>();
  StreamSubscription<String>? _mqttSub;
  StreamSubscription<bool>? _networkSub;
  String? _value;
  bool _connected = false;

  @override
  void initState() {
    super.initState();
    _mqttSub = _mqtt.messages.listen((value) {
      if (mounted) {
        setState(() {
          _value = value;
          _connected = true;
        });
      }
    });
    // Коли інтернет повертається - пробуємо підключитись знову
    _networkSub = _network.onChange.listen((online) {
      if (online) _connect();
    });
    _connect();
  }

  Future<void> _connect() async {
    try {
      await _mqtt.connect();
    } catch (_) {
      if (mounted) setState(() => _connected = false);
    }
  }

  @override
  void dispose() {
    _mqttSub?.cancel();
    _networkSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SensorCard(
      title: 'Температура (MQTT)',
      value: _value == null ? '--' : '$_value °C',
      icon: Icons.thermostat,
      subtitle: _connected
          ? 'Підключено до брокера'
          : 'Очікування даних / немає зʼєднання',
    );
  }
}
