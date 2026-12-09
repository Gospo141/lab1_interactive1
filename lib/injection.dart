import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/blocs/auth/auth_cubit.dart';
import 'package:smart_home/blocs/auth/register_cubit.dart';
import 'package:smart_home/blocs/devices/devices_cubit.dart';
import 'package:smart_home/blocs/network/network_cubit.dart';
import 'package:smart_home/blocs/sensor/sensor_cubit.dart';
import 'package:smart_home/config.dart';
import 'package:smart_home/data/api_client.dart';
import 'package:smart_home/data/cached_device_repository.dart';
import 'package:smart_home/data/local_auth_repository.dart';
import 'package:smart_home/data/local_device_repository.dart';
import 'package:smart_home/data/remote_device_repository.dart';
import 'package:smart_home/domain/repositories/auth_repository.dart';
import 'package:smart_home/domain/repositories/device_repository.dart';
import 'package:smart_home/services/mqtt_service.dart';
import 'package:smart_home/services/network_service.dart';

final GetIt sl = GetIt.instance;

Future<void> setupDependencies() async {
  final prefs = await SharedPreferences.getInstance();
  final local = LocalDeviceRepository(prefs);
  final remote = RemoteDeviceRepository(
    ApiClient(AppConfig.apiBaseUrl, http.Client()),
  );

  sl.registerSingleton<AuthRepository>(LocalAuthRepository(prefs));
  sl.registerSingleton<DeviceRepository>(
    CachedDeviceRepository(remote: remote, local: local),
  );
  sl.registerSingleton<NetworkService>(NetworkService());
  sl.registerSingleton<MqttService>(MqttService());

  sl.registerLazySingleton<AuthCubit>(() => AuthCubit(sl(), sl()));
  sl.registerLazySingleton<DevicesCubit>(() => DevicesCubit(sl()));
  sl.registerLazySingleton<SensorCubit>(() => SensorCubit(sl(), sl()));
  sl.registerLazySingleton<NetworkCubit>(() => NetworkCubit(sl()));
  sl.registerFactory<RegisterCubit>(() => RegisterCubit(sl()));
}
