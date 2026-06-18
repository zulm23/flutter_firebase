import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/features/authentication/domain/entities/user_entity.dart';
import 'package:flutter_store/features/authentication/presentation/providers/auth/auth_provider.dart';
import 'package:flutter_store/features/authentication/presentation/providers/auth/auth_ui_provider.dart';
import 'package:flutter_store/shared/widgets/snackbar/alert_info.dart';
import 'package:flutter_store/features/authentication/presentation/widgets/signup_termandcondiotioncheck.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/shared/widgets/popup/full_screen_loader.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class SignupForm extends ConsumerStatefulWidget {
  const SignupForm({super.key});

  @override
  ConsumerState<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends ConsumerState<SignupForm> {
  late TextEditingController usernameController;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController phoneNumberController;

  ///====FORM KEY FOR FORM VALIDATION
  GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    usernameController = TextEditingController();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    phoneNumberController = TextEditingController();

    ref.listenManual(authProvider, (previous, next) {
      next.when(
        data: (_) {
          TFullScreenLoader.stopLoading(context);
          TAlertInfo.show(
            context,
            "Congratulation, your account has been created",
            StatusAlertInfo.success,
          );
          if (context.mounted) {
            context.push(
              RouteName.verify_email,
              extra: emailController.text.trim(),
            );
          }
        },
        error: (Object error, StackTrace stackTrace) {
          TFullScreenLoader.stopLoading(context);

          TAlertInfo.show(context, error.toString(), StatusAlertInfo.error);
        },
        loading: () {
          TFullScreenLoader.openLoadingDialog(
            context,
            "We are processing your information",
            TImages.animation.loading,
          );
        },
      );
    });
  }

  @override
  void dispose() {
    super.dispose();

    print("==Sign UP On disposed==");
    usernameController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneNumberController.dispose();
  }

  Future<void> onPressed() async {
    if (!signUpFormKey.currentState!.validate()) {
      return;
    }

    if (!ref.read(
      authUiProvider.select((state) => state.privacyPoliceSignUp),
    )) {
      TAlertInfo.show(
        context,
        "Accept Privacy Policy first",
        StatusAlertInfo.error,
      );
      return;
    }

    ref
        .read(authProvider.notifier)
        .signUp(
          UserEntity(
            username: usernameController.text.trim(),
            firstName: firstNameController.text.trim(),
            lastName: lastNameController.text.trim(),
            password: passwordController.text.trim(),
            email: emailController.text.trim(),
            phoneNumber: phoneNumberController.text.trim(),
            id: "",
            profilePicture: "",
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final hidePassword = ref.watch(
      authUiProvider.select((state) => state.obscurePasswordSignUp),
    );

    return Form(
      key: signUpFormKey,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: firstNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "First name is required";
                    }
                    return null;
                  },
                  expands: false,
                  decoration: InputDecoration(
                    labelText: "First Name",
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
              SizedBox(width: TSizes.spaceBtwInputFields),
              Expanded(
                child: TextFormField(
                  controller: lastNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Last name is required";
                    }
                    return null;
                  },
                  expands: false,
                  decoration: InputDecoration(
                    labelText: "Last Name",
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: TSizes.spaceBtwInputFields),
          // USERNAME
          TextFormField(
            controller: usernameController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Username name is required";
              }
              return null;
            },
            expands: false,
            decoration: InputDecoration(
              labelText: "Username",
              prefixIcon: Icon(Iconsax.user_edit),
            ),
          ),
          SizedBox(height: TSizes.spaceBtwInputFields),
          // EMAIL
          TextFormField(
            controller: emailController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Email name is required";
              }
              return null;
            },
            expands: false,
            decoration: InputDecoration(
              labelText: "Email",
              prefixIcon: Icon(Iconsax.direct),
            ),
          ),
          SizedBox(height: TSizes.spaceBtwInputFields),
          // PHONE NUMBER
          TextFormField(
            controller: phoneNumberController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Phone number name is required";
              }
              return null;
            },
            expands: false,
            decoration: InputDecoration(
              labelText: "Phone Number",
              prefixIcon: Icon(Iconsax.call),
            ),
          ),
          SizedBox(height: TSizes.spaceBtwInputFields),
          // PASSWORD
          TextFormField(
            controller: passwordController,
            obscureText: hidePassword,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Password name is required";
              }
              return null;
            },
            expands: false,
            decoration: InputDecoration(
              labelText: "Password",
              prefixIcon: Icon(Iconsax.password_check),
              suffixIcon: IconButton(
                icon: Icon(hidePassword ? Iconsax.eye_slash : Iconsax.eye),
                onPressed: ref
                    .read(authUiProvider.notifier)
                    .toggleObsecurePasswordSignUp,
              ),
            ),
          ),
          SizedBox(height: TSizes.spaceBetweenSections),

          // TERM AND CONDITION CHECKBOX
          SignupTermandConditionCheck(),
          SizedBox(height: TSizes.spaceBetweenSections),
          // SIGN UP BUTTON
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              // key: signUpFormKey,
              onPressed: () async {
                await onPressed();
              },
              child: Text('Create Account'),
            ),
          ),
        ],
      ),
    );
  }
}
