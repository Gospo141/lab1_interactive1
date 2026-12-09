import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_home/domain/app_exception.dart';
import 'package:smart_home/services/mqtt_service.dart';
import 'package:smart_home/services/network_service.dart';

class SensorState {
  final String? value;
  final bool connected;

  const SensorState({this.value, this.connected = false});
}

class SensorCubit extends Cubit<SensorState> {
  final MqttService _mqtt;
  final NetworkService _network;
  StreamSubscription<String>? _mqttSub;
  StreamSubscription<bool>? _networkSub;

  SensorCubit(this._mqtt, this._network) : super(const SensorState());

  Future<void> start() async {
    _mqttSub ??= _mqtt.messages.listen(
      (value) => emit(SensorState(value: value, connected: true)),
    );
    _networkSub ??= _network.onChange.listen((online) {
      if (online) _connect();
    });
    await _connect();
  }

  Future<void> _connect() async {
    try {
      await _mqtt.connect();
    } on AppException {
      emit(SensorState(value: state.value));
    }
  }

  @override
  Future<void> close() {
    _mqttSub?.cancel(); // закриваємо підписки, щоб не було витоків
    _networkSub?.cancel();
    _mqtt.disconnect();
    return super.close();
  }
}
