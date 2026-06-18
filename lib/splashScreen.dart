import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class SplashScreenApp extends ConsumerStatefulWidget {
  const SplashScreenApp({super.key});

  @override
  ConsumerState<SplashScreenApp> createState() => _SplashScreenAppState();
}

class _SplashScreenAppState extends ConsumerState<SplashScreenApp> {
  @override
  void initState() {
    super.initState();

    // Future.microtask(() async {
    //   final authState = await ref.read(loginControllerProvider.future);
    //   if (!mounted) return;

    //   if (authState != null) {
    //     context.go(AppRoute.home);
    //   } else {
    //     context.go(AppRoute.login);
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);
    return Scaffold(
      backgroundColor: isDark ? TColors.dark : TColors.white,
      body: Padding(
        padding: const EdgeInsets.all(TSizes.sm),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const FlutterLogo(size: 120,),
              SizedBox(height: 24,),
              const CircularProgressIndicator()
            ],
          ),
        ),
      ),
    );
  }
}
