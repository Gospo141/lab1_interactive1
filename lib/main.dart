import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_home/blocs/auth/auth_cubit.dart';
import 'package:smart_home/blocs/auth/auth_state.dart';
import 'package:smart_home/blocs/auth/register_cubit.dart';
import 'package:smart_home/blocs/devices/devices_cubit.dart';
import 'package:smart_home/blocs/network/network_cubit.dart';
import 'package:smart_home/blocs/sensor/sensor_cubit.dart';
import 'package:smart_home/features/auth/login_screen.dart';
import 'package:smart_home/features/auth/registration_screen.dart';
import 'package:smart_home/features/home/main_screen.dart';
import 'package:smart_home/features/profile/profile_screen.dart';
import 'package:smart_home/injection.dart';
import 'package:smart_home/shared/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();

  final auth = sl<AuthCubit>();
  await auth.checkSession();
  final loggedIn = auth.state.status == AuthStatus.authenticated;
  if (loggedIn) {
    sl<DevicesCubit>().load();
    sl<SensorCubit>().start();
  }
  runApp(MyApp(initialRoute: loggedIn ? '/main' : '/login'));
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<AuthCubit>()),
        BlocProvider.value(value: sl<DevicesCubit>()),
        BlocProvider.value(value: sl<SensorCubit>()),
        BlocProvider.value(value: sl<NetworkCubit>()),
      ],
      child: MaterialApp(
        title: 'Smart Home IoT',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        initialRoute: initialRoute,
        routes: {
          '/login': (_) => const LoginScreen(),
          '/register': (_) => BlocProvider(
            create: (_) => sl<RegisterCubit>(),
            child: const RegistrationScreen(),
          ),
          '/main': (_) => const MainScreen(),
          '/profile': (_) => const ProfileScreen(),
        },
      ),
    );
  }
}
