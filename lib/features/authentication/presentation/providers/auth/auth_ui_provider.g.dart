// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_ui_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AuthUiNotifier)
final authUiProvider = AuthUiNotifierProvider._();

final class AuthUiNotifierProvider
    extends $NotifierProvider<AuthUiNotifier, AuthUiState> {
  AuthUiNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authUiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authUiNotifierHash();

  @$internal
  @override
  AuthUiNotifier create() => AuthUiNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthUiState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthUiState>(value),
    );
  }
}

String _$authUiNotifierHash() => r'956811a304f3de2b103d4908d0af4e8d61cde116';

abstract class _$AuthUiNotifier extends $Notifier<AuthUiState> {
  AuthUiState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AuthUiState, AuthUiState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthUiState, AuthUiState>,
              AuthUiState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
