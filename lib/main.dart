import 'package:flutter/material.dart';
// import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/app/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_store/core/storage/shared_pref_service.dart';
import 'firebase_options.dart';
import "package:native_splash_screen/native_splash_screen.dart" as nss;

Future<void> main() async {
  //  add Widget binding
  final WidgetsBinding widgetsBinding =
      WidgetsFlutterBinding.ensureInitialized();

  ///Agar SharedPref langsung siap.
  await StorageService().init();


  // initialize firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  ).then((value) {
    /// close native desktop splash
    widgetsBinding.addPostFrameCallback((timeStamp) async {
      await nss.close(animation: nss.CloseAnimation.fade);

      //  splash screen phone and web
      // FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
    });
  });

  // initialize autentication

  /// init first time
  // final container = ProviderContainer();
  // final initialRoute = await container
  //     .read(authStateControllerProvider.notifier)
  //     .checkFirstTimeUser();

  runApp(
    ProviderScope(
      // overrides: [initialRouteProvider.overrideWithValue(initialRoute)],
      child: App(),
    ),
  );
}
