
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'onboarding_state.g.dart';

@riverpod
class OnboardingState extends _$OnboardingState {
  @override
  int build() {
    return 0;
  }
  /// OnBoarding
  // update current index when page scrooled;
  void updatePageIndicator(int index) {
    state = index;
  }

  // jump to the spcified dot selected page
  void dotNavigationClicked(int index) {
    state = index;
  }

  void skipPage() {
    state = 2;
  }
}