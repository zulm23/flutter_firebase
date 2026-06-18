import 'package:flutter/material.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/rounded_container.dart';
import 'package:flutter_store/shared/widgets/product/cart/coupon_widget.dart';
import 'package:flutter_store/shared/widgets/success_screen/success_screen.dart';
import 'package:flutter_store/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:flutter_store/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:flutter_store/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:flutter_store/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:go_router/go_router.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);
    return Scaffold(
      appBar: TAppbar(
        showBackArror: true,
        title: Text(
          "Order Review",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(TSizes.defaultSpacing),
        child: Column(
          children: [
            ///item in cart
            CartItems(),
            SizedBox(height: TSizes.spaceBetweenSections),

            ///Coupon Text field
            CouponCode(),
            SizedBox(height: TSizes.spaceBetweenSections),

            ///Billing Section
            RoundedContainer(
              showBorder: true,
              padding: EdgeInsets.all(TSizes.defaultSpacing),
              bgColor: isDark ? TColors.black : TColors.white,
              child: Column(
                children: [
                  ///Pricing
                  BillingPaymentSection(),
                  SizedBox(height: TSizes.spaceBetweenItems),

                  ///divider
                  Divider(),
                  SizedBox(height: TSizes.spaceBetweenItems),

                  ///payment method
                  BillingAmountSection(),
                  SizedBox(height: TSizes.spaceBetweenItems),

                  ///address
                  BillingAddressSection(),
                  SizedBox(height: TSizes.spaceBetweenItems),
                ],
              ),
            ),
            SizedBox(height: TSizes.spaceBetweenSections),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(TSizes.defaultSpacing),

        /// Checkout button
        child: ElevatedButton(
          onPressed: () {
            context.push(
              RouteName.screen_success,
              extra: SuccessScreenData(
                image: TImages.succes_winner,
                title: "Payment SUCCESS",
                subtitle: "Your item will bi shipped soon",
                screenPath: RouteName.navigation_menu,
              ),
            );
          },
          child: Text("CheckOut Total : Rp. 256"),
        ),
      ),
    );
  }
}
