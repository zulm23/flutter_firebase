import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dashboard_index_provider.g.dart';

@riverpod
class DashboardIndex extends _$DashboardIndex {
  @override
  int build() => 0;

  void changeIndex(int index) {
    state = index;
  }
}
