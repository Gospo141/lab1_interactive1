import 'package:material_ui/material_ui.dart';
import 'package:smart_home/domain/app_exception.dart';
import 'package:smart_home/domain/models/device.dart';
import 'package:smart_home/domain/repositories/device_repository.dart';
import 'package:smart_home/features/home/device_dialog.dart';
import 'package:smart_home/features/home/device_grid.dart';
import 'package:smart_home/features/home/error_view.dart';
import 'package:smart_home/features/home/network_banner.dart';
import 'package:smart_home/features/home/sensor_tile.dart';
import 'package:smart_home/injection.dart';
import 'package:smart_home/shared/theme/app_theme.dart';
import 'package:smart_home/shared/widgets/snack.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final DeviceRepository _repo = sl<DeviceRepository>();
  late Future<List<Device>> _future = _repo.getAll();

  void _reload() {
    if (!mounted) return;
    setState(() {
      _future = _repo.getAll();
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
    } on AppException catch (e) {
      if (mounted) showSnack(context, e.message);
    }
    _reload();
  }

  Future<void> _add() async {
    final device = await showDeviceDialog(context);
    if (device != null) await _run(() => _repo.add(device));
  }

  Future<void> _edit(Device device) async {
    final updated = await showDeviceDialog(context, initial: device);
    if (updated != null) await _run(() => _repo.update(updated));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        onPressed: _add,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          const NetworkBanner(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SensorTile(),
                  const SizedBox(height: AppSizes.padding),
                  Expanded(child: _buildDevices()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDevices() {
    return FutureBuilder<List<Device>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          final error = snapshot.error;
          final text = error is AppException
              ? error.message
              : 'Невідома помилка';
          return ErrorView(message: text, onRetry: _reload);
        }
        final devices = snapshot.data ?? [];
        if (devices.isEmpty) {
          return const Center(child: Text('Пристроїв ще немає. Натисніть +'));
        }
        return DeviceGrid(
          devices: devices,
          onToggle: (d, value) =>
              _run(() => _repo.update(d.copyWith(isOn: value))),
          onEdit: _edit,
          onDelete: (d) => _run(() => _repo.delete(d.id)),
        );
      },
    );
  }
}
