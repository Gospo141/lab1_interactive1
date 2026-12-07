import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_home/blocs/network/network_cubit.dart';
import 'package:smart_home/shared/widgets/offline_bar.dart';

class NetworkBanner extends StatelessWidget {
  const NetworkBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NetworkCubit, bool>(
      builder: (context, online) {
        return online ? const SizedBox.shrink() : const OfflineBar();
      },
    );
  }
}
