import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:smart_home/injection.dart';
import 'package:smart_home/services/network_service.dart';
import 'package:smart_home/shared/widgets/offline_bar.dart';

// Слухає стан мережі та показує червону плашку, коли інтернету немає
class NetworkBanner extends StatefulWidget {
  const NetworkBanner({super.key});

  @override
  State<NetworkBanner> createState() => _NetworkBannerState();
}

class _NetworkBannerState extends State<NetworkBanner> {
  final NetworkService _network = sl<NetworkService>();
  StreamSubscription<bool>? _subscription;
  bool _online = true;

  @override
  void initState() {
    super.initState();
    _network.isOnline().then(_setOnline);
    _subscription = _network.onChange.listen(_setOnline);
  }

  void _setOnline(bool value) {
    if (mounted) setState(() => _online = value);
  }

  @override
  void dispose() {
    _subscription?.cancel(); // важливо: інакше буде витік памʼяті
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _online ? const SizedBox.shrink() : const OfflineBar();
  }
}
