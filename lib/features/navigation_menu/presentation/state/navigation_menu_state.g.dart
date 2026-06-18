// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'navigation_menu_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NavigationMenuState)
final navigationMenuStateProvider = NavigationMenuStateProvider._();

final class NavigationMenuStateProvider
    extends $NotifierProvider<NavigationMenuState, int> {
  NavigationMenuStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'navigationMenuStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$navigationMenuStateHash();

  @$internal
  @override
  NavigationMenuState create() => NavigationMenuState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$navigationMenuStateHash() =>
    r'29ab8a61f03da7568e60c68ec6dccd29b297b929';

abstract class _$NavigationMenuState extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
