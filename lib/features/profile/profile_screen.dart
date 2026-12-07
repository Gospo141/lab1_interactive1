import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_home/blocs/auth/auth_cubit.dart';
import 'package:smart_home/blocs/auth/auth_state.dart';
import 'package:smart_home/shared/widgets/confirm_dialog.dart';
import 'package:smart_home/shared/widgets/profile_view.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final cubit = context.read<AuthCubit>();
    final confirmed = await showConfirmDialog(
      context,
      title: 'Вихід',
      text: 'Ви впевнені, що хочете вийти з акаунта?',
    );
    if (confirmed) cubit.logout();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (prev, curr) => curr.status == AuthStatus.unauthenticated,
      listener: (context, state) {
        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Профіль')),
          body: ProfileView(
            name: state.user?.name ?? '',
            email: state.user?.email ?? '',
            onLogout: () => _logout(context),
          ),
        );
      },
    );
  }
}
