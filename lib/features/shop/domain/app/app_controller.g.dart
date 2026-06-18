// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AppController)
final appControllerProvider = AppControllerProvider._();

final class AppControllerProvider
    extends $NotifierProvider<AppController, AppModel> {
  AppControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appControllerHash();

  @$internal
  @override
  AppController create() => AppController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppModel>(value),
    );
  }
}

String _$appControllerHash() => r'497b8bf1295b8e0b40cb7de079e9ab7b32d887b3';

abstract class _$AppController extends $Notifier<AppModel> {
  AppModel build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AppModel, AppModel>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppModel, AppModel>,
              AppModel,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
