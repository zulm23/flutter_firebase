import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'navigation_menu_state.g.dart';

@riverpod
class NavigationMenuState extends _$NavigationMenuState {
  @override
  int build() {
    return 0;
  }

  void changeNavigation(int i) {
    state = i;
  }
}
