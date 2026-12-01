import 'package:connectivity_plus/connectivity_plus.dart';

// Сервіс перевірки інтернету (UI не працює з connectivity_plus напряму)
class NetworkService {
  final Connectivity _connectivity = Connectivity();

  Future<bool> isOnline() async {
    final result = await _connectivity.checkConnectivity();
    return _hasConnection(result);
  }

  // Потік: true - інтернет є, false - немає
  Stream<bool> get onChange =>
      _connectivity.onConnectivityChanged.map(_hasConnection);

  bool _hasConnection(List<ConnectivityResult> results) {
    return results.any((r) => r != ConnectivityResult.none);
  }
}
