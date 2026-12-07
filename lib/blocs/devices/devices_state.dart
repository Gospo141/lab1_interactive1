import 'package:smart_home/domain/models/device.dart';

enum DevicesStatus { loading, success, failure }

class DevicesState {
  final DevicesStatus status;
  final List<Device> devices;
  final String? error; // помилка завантаження (екран Error)
  final String? actionError; // помилка дії (показується у SnackBar)

  const DevicesState({
    this.status = DevicesStatus.loading,
    this.devices = const [],
    this.error,
    this.actionError,
  });
}
