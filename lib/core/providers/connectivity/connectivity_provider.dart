import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_provider.g.dart';

/*
Listen internet
ref.listen(
  connectivityNotifierProvider,
  (_, next) {

    if (next ==
        ConnectionStatus
            .disconnected) {

      context.showSnackBar(
        'Tidak ada koneksi internet',
      );
    }
  },
);
UI indicator
final status = ref.watch(
  connectivityNotifierProvider,
);

if (status ==
    ConnectionStatus
        .disconnected) {

  return const NoInternetPage();
}
*/
enum ConnectionStatus { connected, disconnected }

@riverpod
class ConnectivityNotifier extends _$ConnectivityNotifier {
  StreamSubscription? _subscription;

  @override
  ConnectionStatus build() {
    _listenConnection();

    ref.onDispose(() {
      _subscription?.cancel();
    });

    return ConnectionStatus.connected;
  }

  void _listenConnection() {
    _subscription = Connectivity().onConnectivityChanged.listen((result) {
      final connected = result != ConnectivityResult.none;

      state = connected
          ? ConnectionStatus.connected
          : ConnectionStatus.disconnected;
    });
  }
}
