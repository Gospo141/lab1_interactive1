import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_home/blocs/auth/register_cubit.dart';
import 'package:smart_home/domain/validators.dart';
import 'package:smart_home/shared/widgets/auth_layout.dart';
import 'package:smart_home/shared/widgets/custom_button.dart';
import 'package:smart_home/shared/widgets/custom_text_field.dart';
import 'package:smart_home/shared/widgets/snack.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<RegisterCubit>().register(
      _name.text,
      _email.text,
      _password.text,
    );
  }

  void _onState(BuildContext context, RegisterState state) {
    if (state.error != null) {
      showSnack(context, state.error!);
    } else if (state.success) {
      showSnack(
        context,
        'Реєстрація успішна. Увійдіть у акаунт',
        isError: false,
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: _onState,
      builder: (context, state) {
        return AuthLayout(
          title: 'Реєстрація',
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  CustomTextField(
                    controller: _name,
                    label: 'Імʼя',
                    icon: Icons.person_outline,
                    validator: Validators.name,
                  ),
                  CustomTextField(
                    controller: _email,
                    label: 'Email',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.email,
                  ),
                  CustomTextField(
                    controller: _password,
                    label: 'Пароль (мінімум 8 символів)',
                    icon: Icons.lock_outline,
                    obscure: true,
                    validator: Validators.password,
                  ),
                  CustomTextField(
                    controller: _confirm,
                    label: 'Повторіть пароль',
                    icon: Icons.lock_outline,
                    obscure: true,
                    validator: (v) =>
                        v != _password.text ? 'Паролі не збігаються' : null,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            CustomButton(
              text: 'Зареєструватися',
              loading: state.loading,
              onPressed: _submit,
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Вже є акаунт? Увійти'),
            ),
          ],
        );
      },
    );
  }
}
