import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_home/blocs/devices/devices_cubit.dart';
import 'package:smart_home/blocs/devices/devices_state.dart';
import 'package:smart_home/features/home/device_dialog.dart';
import 'package:smart_home/features/home/devices_view.dart';
import 'package:smart_home/features/home/network_banner.dart';
import 'package:smart_home/features/home/sensor_tile.dart';
import 'package:smart_home/shared/theme/app_theme.dart';
import 'package:smart_home/shared/widgets/snack.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  Future<void> _add(BuildContext context) async {
    final cubit = context.read<DevicesCubit>();
    final device = await showDeviceDialog(context);
    if (device != null) cubit.add(device);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DevicesCubit, DevicesState>(
      listenWhen: (prev, curr) => curr.actionError != null,
      listener: (context, state) => showSnack(context, state.actionError!),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Мій розумний дім'),
          actions: [
            IconButton(
              icon: const Icon(Icons.person_outline),
              onPressed: () => Navigator.pushNamed(context, '/profile'),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _add(context),
          child: const Icon(Icons.add),
        ),
        body: const Column(
          children: [
            NetworkBanner(),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(AppSizes.padding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SensorTile(),
                    SizedBox(height: AppSizes.padding),
                    Expanded(child: DevicesView()),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
