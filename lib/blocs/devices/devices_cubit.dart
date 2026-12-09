import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_home/blocs/devices/devices_state.dart';
import 'package:smart_home/domain/app_exception.dart';
import 'package:smart_home/domain/models/device.dart';
import 'package:smart_home/domain/repositories/device_repository.dart';

class DevicesCubit extends Cubit<DevicesState> {
  final DeviceRepository _repo;

  DevicesCubit(this._repo) : super(const DevicesState());

  Future<void> load() async {
    emit(DevicesState(devices: state.devices));
    try {
      final list = await _repo.getAll();
      emit(DevicesState(status: DevicesStatus.success, devices: list));
    } on AppException catch (e) {
      emit(
        DevicesState(
          status: DevicesStatus.failure,
          devices: state.devices,
          error: e.message,
        ),
      );
    }
  }

  Future<void> add(Device device) => _perform(() => _repo.add(device));

  Future<void> update(Device device) => _perform(() => _repo.update(device));

  Future<void> toggle(Device device, bool value) {
    return _perform(() => _repo.update(device.copyWith(isOn: value)));
  }

  Future<void> delete(String id) => _perform(() => _repo.delete(id));

  Future<void> _perform(Future<void> Function() action) async {
    try {
      await action();
      final list = await _repo.getAll();
      emit(DevicesState(status: DevicesStatus.success, devices: list));
    } on AppException catch (e) {
      emit(
        DevicesState(
          status: DevicesStatus.success,
          devices: state.devices,
          actionError: e.message,
        ),
      );
    }
  }
}
