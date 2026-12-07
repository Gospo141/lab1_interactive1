import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_home/blocs/auth/auth_cubit.dart';
import 'package:smart_home/blocs/auth/auth_state.dart';
import 'package:smart_home/blocs/devices/devices_cubit.dart';
import 'package:smart_home/blocs/sensor/sensor_cubit.dart';
import 'package:smart_home/domain/validators.dart';
import 'package:smart_home/shared/widgets/auth_layout.dart';
import 'package:smart_home/shared/widgets/custom_button.dart';
import 'package:smart_home/shared/widgets/custom_text_field.dart';
import 'package:smart_home/shared/widgets/snack.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().login(_email.text, _password.text);
  }

  void _onState(BuildContext context, AuthState state) {
    if (state.error != null) {
      showSnack(context, state.error!);
    } else if (state.status == AuthStatus.authenticated) {
      context.read<DevicesCubit>().load();
      context.read<SensorCubit>().start();
      Navigator.pushReplacementNamed(context, '/main');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (prev, curr) =>
          curr.error != null ||
          (curr.status == AuthStatus.authenticated &&
              prev.status != AuthStatus.authenticated),
      listener: _onState,
      builder: (context, state) {
        return AuthLayout(
          title: 'Вхід у Smart Home',
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  CustomTextField(
                    controller: _email,
                    label: 'Email',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.email,
                  ),
                  CustomTextField(
                    controller: _password,
                    label: 'Пароль',
                    icon: Icons.lock_outline,
                    obscure: true,
                    validator: Validators.password,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            CustomButton(
              text: 'Увійти',
              loading: state.loading,
              onPressed: _submit,
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/register'),
              child: const Text('Немає акаунта? Зареєструватися'),
            ),
          ],
        );
      },
    );
  }
}
