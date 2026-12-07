import 'package:smart_home/data/api_client.dart';
import 'package:smart_home/data/device_mapper.dart';
import 'package:smart_home/domain/app_exception.dart';
import 'package:smart_home/domain/models/device.dart';
import 'package:smart_home/domain/repositories/device_repository.dart';

class RemoteDeviceRepository implements DeviceRepository {
  final ApiClient _api;

  RemoteDeviceRepository(this._api);

  @override
  Future<List<Device>> getAll() async {
    final data = await _api.request('GET', '/devices');
    try {
      return (data as List)
          .map((e) => deviceFromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      throw const AppException('Помилка обробки даних сервера');
    }
  }

  @override
  Future<void> add(Device device) async {
    await _api.request(
      'POST',
      '/devices',
      body: deviceToJson(device, withId: false),
    );
  }

  @override
  Future<void> update(Device device) async {
    await _api.request(
      'PUT',
      '/devices/${device.id}',
      body: deviceToJson(device),
    );
  }

  @override
  Future<void> delete(String id) async {
    await _api.request('DELETE', '/devices/$id');
  }
}
