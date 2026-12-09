import 'package:smart_home/data/local_device_repository.dart';
import 'package:smart_home/data/remote_device_repository.dart';
import 'package:smart_home/domain/app_exception.dart';
import 'package:smart_home/domain/models/device.dart';
import 'package:smart_home/domain/repositories/device_repository.dart';

class CachedDeviceRepository implements DeviceRepository {
  final RemoteDeviceRepository _remote;
  final LocalDeviceRepository _local;

  CachedDeviceRepository({required this._remote, required this._local});

  @override
  Future<List<Device>> getAll() async {
    try {
      final devices = await _remote.getAll();
      await _local.saveAll(devices);
      return devices;
    } on AppException {
      final cached = await _local.getAll();
      if (cached.isNotEmpty) return cached;
      rethrow;
    }
  }

  @override
  Future<void> add(Device device) => _remote.add(device);

  @override
  Future<void> update(Device device) => _remote.update(device);

  @override
  Future<void> delete(String id) => _remote.delete(id);
}
