import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_home/blocs/devices/devices_cubit.dart';
import 'package:smart_home/blocs/devices/devices_state.dart';
import 'package:smart_home/domain/models/device.dart';
import 'package:smart_home/features/home/device_dialog.dart';
import 'package:smart_home/features/home/device_grid.dart';
import 'package:smart_home/features/home/error_view.dart';

class DevicesView extends StatelessWidget {
  const DevicesView({super.key});

  Future<void> _edit(BuildContext context, Device device) async {
    final cubit = context.read<DevicesCubit>();
    final updated = await showDeviceDialog(context, initial: device);
    if (updated != null) cubit.update(updated);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DevicesCubit>();
    return BlocBuilder<DevicesCubit, DevicesState>(
      builder: (context, state) {
        if (state.status == DevicesStatus.loading && state.devices.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == DevicesStatus.failure) {
          return ErrorView(
            message: state.error ?? 'Невідома помилка',
            onRetry: cubit.load,
          );
        }
        if (state.devices.isEmpty) {
          return const Center(child: Text('Пристроїв ще немає. Натисніть +'));
        }
        return DeviceGrid(
          devices: state.devices,
          onToggle: cubit.toggle,
          onEdit: (device) => _edit(context, device),
          onDelete: (device) => cubit.delete(device.id),
        );
      },
    );
  }
}
