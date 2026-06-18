import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/features/shop/screens/order/widgets/order_list.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // APPBAR
      appBar: TAppbar(
        showBackArror: true,
        title: Text(
          'My Order',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      // BODY
      body: Padding(
        padding: EdgeInsets.all(TSizes.defaultSpacing),
        child: OrderList(),
      ),
    );
  }
}
