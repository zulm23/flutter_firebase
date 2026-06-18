import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_store/core/errors/exception.dart';

abstract class NetworkInfo {
  Stream<bool> get onStatusChange;
  Future<bool> get isConnected;
}

class ConnectivityService implements NetworkInfo {
  ConnectivityService(this._connectivity);

  final Connectivity _connectivity;

  @override
  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }

  @override
  Stream<bool> get onStatusChange =>
      _connectivity.onConnectivityChanged.map((event) {
        return event != ConnectivityResult.none;
      });
}

mixin ConnectionInfo {
  final _connectionInfo = ConnectivityService(Connectivity());
  Future<void> isConnected() async {
    final connect = await _connectionInfo.isConnected;
    if (!connect) throw throw NetworkException("Check your Connection");
  }
}
