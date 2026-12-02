import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/data/local_auth_repository.dart';
import 'package:smart_home/data/local_device_repository.dart';
import 'package:smart_home/domain/repositories/auth_repository.dart';
import 'package:smart_home/domain/repositories/device_repository.dart';
import 'package:smart_home/services/mqtt_service.dart';
import 'package:smart_home/services/network_service.dart';

final GetIt sl = GetIt.instance;

Future<void> setupDependencies() async {
  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<AuthRepository>(LocalAuthRepository(prefs));
  sl.registerSingleton<DeviceRepository>(LocalDeviceRepository(prefs));

  sl.registerSingleton<NetworkService>(NetworkService());
  sl.registerSingleton<MqttService>(MqttService());
}
