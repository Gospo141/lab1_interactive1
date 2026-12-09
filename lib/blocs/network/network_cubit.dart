import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_home/services/network_service.dart';

class NetworkCubit extends Cubit<bool> {
  final NetworkService _network;
  StreamSubscription<bool>? _subscription;

  NetworkCubit(this._network) : super(true) {
    _init();
  }

  Future<void> _init() async {
    final online = await _network.isOnline();
    if (isClosed) return;
    emit(online);
    _subscription = _network.onChange.listen((value) {
      if (!isClosed) emit(value);
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
