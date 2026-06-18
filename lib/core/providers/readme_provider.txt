Dalam arsitektur yang tadi kita buat, sebenarnya:

core/providers/
├── dio_provider.dart
└── router_provider.dart

opsional, karena dio_client.dart dan app_router.dart sudah memakai Riverpod Generator (@riverpod).

Tapi kalau ingin dipisahkan agar dependency injection lebih clean (sering dipakai di enterprise project), berikut contoh implementasi yang rapi.

Struktur:

core/
├── network/
│   └── dio_client.dart
│
├── router/
│   └── app_router.dart
│
└── providers/
    ├── dio_provider.dart
    └── router_provider.dart

Tujuannya:

provider global terpusat
mudah override saat testing
dependency injection lebih clean
menghindari coupling antar folder
1. dio_provider.dart

Lokasi:

lib/core/providers/dio_provider.dart

Isi:

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../network/dio_client.dart';

part 'dio_provider.g.dart';

@riverpod
Dio dioClient(
  Ref ref,
) {

  return ref.watch(
    dioProvider,
  );
}
Kenapa begini?

Karena:

ref.watch(dioProvider)

berasal dari:

dio_client.dart

Dengan wrapper ini:

feature tidak perlu tahu lokasi asli dio_client.dart.

Cukup:

import
'core/providers/dio_provider.dart';

Jadi dependency lebih stabil.

Pemakaian
Datasource
@riverpod
AuthRemoteDatasource
authDatasource(
  Ref ref,
) {

  return AuthRemoteDatasourceImpl(
    ref.watch(
      dioClientProvider,
    ),
  );
}
2. router_provider.dart

Lokasi:

lib/core/providers/router_provider.dart

Isi:

import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../router/app_router.dart';

part 'router_provider.g.dart';

@riverpod
GoRouter router(
  Ref ref,
) {

  return ref.watch(
    appRouterProvider,
  );
}
Pemakaian di app.dart
Sebelum
final router =
    ref.watch(
  appRouterProvider,
);
Sesudah

Lebih clean:

import 'core/providers/router_provider.dart';

class App
    extends ConsumerWidget {

  const App({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {

    final router =
        ref.watch(
      routerProvider,
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner:
          false,

      routerConfig: router,
    );
  }
}
Generate

Karena pakai Riverpod Generator:

dart run build_runner build -d

atau:

dart run build_runner watch -d
Hasil provider

Riverpod Generator akan membuat:

dioClientProvider
routerProvider
Best Practice Enterprise

Biasanya provider global dipisah:

core/providers/
├── dio_provider.dart
├── router_provider.dart
├── storage_provider.dart
├── shared_pref_provider.dart
├── secure_storage_provider.dart
├── theme_provider.dart
└── connectivity_provider.dart

Supaya semua dependency global ada satu tempat.

Tetapi ada rekomendasi penting

Kalau project masih medium:

JANGAN buat wrapper provider terlalu banyak.

Karena sudah punya:

dioProvider
appRouterProvider

di file aslinya.

Jadi cukup:

network/dio_client.dart
router/app_router.dart

dan langsung:

ref.watch(dioProvider)

ref.watch(appRouterProvider)

Lebih simpel dan tidak over-engineering.

Saya biasanya baru buat folder:

core/providers/

kalau aplikasi sudah besar (30–50+ feature) atau ada banyak override/testing dependency.