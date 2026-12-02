import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/data/local_auth_repository.dart';
import 'package:smart_home/data/local_device_repository.dart';
import 'package:smart_home/domain/repositories/auth_repository.dart';
import 'package:smart_home/domain/repositories/device_repository.dart';

final GetIt sl = GetIt.instance;

Future<void> setupDependencies() async {
  final prefs = await SharedPreferences.getInstance();

  sl.registerSingleton<AuthRepository>(LocalAuthRepository(prefs));
  sl.registerSingleton<DeviceRepository>(LocalDeviceRepository(prefs));
}
