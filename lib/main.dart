import 'package:material_ui/material_ui.dart';
import 'package:smart_home/domain/repositories/auth_repository.dart';
import 'package:smart_home/features/auth/login_screen.dart';
import 'package:smart_home/features/auth/registration_screen.dart';
import 'package:smart_home/features/home/main_screen.dart';
import 'package:smart_home/features/profile/profile_screen.dart';
import 'package:smart_home/injection.dart';
import 'package:smart_home/shared/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();

  // Автологін: якщо в сховищі є сесія, одразу відкриваємо головний екран
  // (інтернет для цього не потрібен - працює і офлайн)
  final user = await sl<AuthRepository>().currentUser();
  runApp(MyApp(initialRoute: user == null ? '/login' : '/main'));
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Home IoT',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      initialRoute: initialRoute,
      routes: {
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegistrationScreen(),
        '/main': (_) => const MainScreen(),
        '/profile': (_) => const ProfileScreen(),
      },
    );
  }
}
