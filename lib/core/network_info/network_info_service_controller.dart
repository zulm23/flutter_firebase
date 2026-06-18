import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_store/core/network_info/network_info_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'network_info_service_controller.g.dart';

@riverpod
NetworkInfo networkInfo(Ref ref) {
  return ConnectivityService(Connectivity());
}
