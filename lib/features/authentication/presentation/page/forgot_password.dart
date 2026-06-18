import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/features/authentication/presentation/providers/auth/auth_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class ForgotPassword extends ConsumerStatefulWidget {
  const ForgotPassword({super.key});

  @override
  ConsumerState<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends ConsumerState<ForgotPassword> {
  late TextEditingController emailController;
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = ref.read(authProvider.notifier);
    final state = ref.watch(authProvider);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              context.go(RouteName.login);
            },
            icon: Icon(Iconsax.back_square),
          ),
          SizedBox(width: 5),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpacing),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //HEADING
              Text(
                "Forgot password",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: TSizes.spaceBetweenItems),
              Text(
                "Don't worry sometimes people can forget too, enter your email and we will send you a password reset link",
                style: Theme.of(context).textTheme.labelMedium,
              ),
              SizedBox(height: TSizes.spaceBetweenSections * 2),

              //TEXT FIELD
              Form(
                key: formKey,
                child: TextFormField(
                  controller: emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Email name is required";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: "email",
                    prefixIcon: Icon(Iconsax.direct_right),
                  ),
                ),
              ),
              SizedBox(height: TSizes.spaceBetweenSections),

              // SUBMIT BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final valid = formKey.currentState!.validate();
                    if (valid) {
                      await ctrl.forgotPassword(emailController.text.trim());
                    }
                    // context.go(RouteName.login);
                  },
                  child: state.isLoading
                      ? CircularProgressIndicator()
                      : Text("submit"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
