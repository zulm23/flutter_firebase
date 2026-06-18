import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/features/authentication/presentation/providers/auth/auth_provider.dart';
import 'package:flutter_store/features/authentication/presentation/providers/auth/auth_ui_provider.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/shared/widgets/snackbar/alert_info.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({super.key});

  @override
  ConsumerState<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  late TextEditingController emailController;
  late TextEditingController passwordController;

  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    emailController = TextEditingController();
    passwordController = TextEditingController();

    emailController.text = "zulmadi@thariq.sch.id";
    passwordController.text = "zulmadi@thariq.sch.id";

    _loadRememberMe();
  }

  @override
  void dispose() {
    super.dispose();

    emailController.dispose();
    passwordController.dispose();
  }

  Future<void> _loadRememberMe() async {
    Future.microtask(() async {
      await ref.read(authUiProvider.notifier).loadRememberMe();
      final remember = ref.read(authUiProvider).rememberMe;

      if (remember) {
        emailController.text = ref.read(authUiProvider).emailLogin;
        passwordController.text = ref.read(authUiProvider).passwordLogin;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ///  CONTROLLER
    final loginController = ref.read(authUiProvider.notifier);

    ///  STATE
    final authState = ref.watch(authProvider);
    final obscurePassword = ref.watch(
      authUiProvider.select((state) => state.obscurePasswordLogin),
    );
    final rememberMe = ref.watch(
      authUiProvider.select((state) => state.rememberMe),
    );

    ref.listen(authProvider, (pre, next) {
      if (next.error != null) {
        TAlertInfo.show(context, next.error.toString(), StatusAlertInfo.error);
      }
    });

    return Form(
      key: loginFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: TSizes.spaceBetweenSections,
        ),
        child: Column(
          children: [
            TextFormField(
              controller: emailController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Email is required";
                }
                if (!RegExp(
                  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                ).hasMatch(value)) {
                  return "Please enter a valid email address";
                }
                return null;
              },
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: "Email",
              ),
            ),
            SizedBox(height: TSizes.defaultSpacing),
            TextFormField(
              controller: passwordController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Password is required";
                }
                return null;
              },
              obscureText: obscurePassword,
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.password_check),
                labelText: "Password",
                suffixIcon: IconButton(
                  onPressed: loginController.toggleObsecurePasswordLogin,
                  icon: Icon(
                    obscurePassword ? Iconsax.eye_slash : Iconsax.eye4,
                  ),
                ),
              ),
            ),
            SizedBox(height: TSizes.spaceBtwInputFields / 2),

            // REMEMBER ME AND FORGOT PASSWORD
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Checkbox(
                      value: rememberMe,
                      onChanged: (value) {
                        loginController.toggleRememberMe(value ?? false);
                      },
                    ),
                    Text("remember me"),
                  ],
                ),

                /// forgot password
                TextButton(
                  onPressed: () {
                    context.go(RouteName.forgot_password);
                  },
                  child: Text("forgot password"),
                ),
              ],
            ),
            SizedBox(height: TSizes.spaceBetweenSections),

            /// SIGN BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: authState.isLoading
                    ? CircularProgressIndicator()
                    : Text("SignIn"),
                onPressed: () async {
                  if (!loginFormKey.currentState!.validate()) return;
                  await ref
                      .read(authProvider.notifier)
                      .signIn(
                        password: passwordController.text.trim(),
                        email: emailController.text.trim(),
                        rememberMe: rememberMe,
                      );
                  // if (loginState.isLoading) {
                  //   TFullScreenLoader.openLoadingDialog(
                  //     context,
                  //     "We are processing your information",
                  //     TImages.animation.loading,
                  //   );
                  // } else {
                  //   TFullScreenLoader.stopLoading(context);
                  // TAlertInfo.show(
                  //   context,
                  //   "===Login Successfully===",
                  //   StatusAlertInfo.success,
                  // );
                  // }
                },
              ),
            ),
            SizedBox(height: TSizes.spaceBetweenItems),

            /// CRAETE ACCOUNT BUTTON
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  context.go(RouteName.singup);
                  // print('OutlinedButton ${RouteName.singup}');
                },
                child: Text("Create Account"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
