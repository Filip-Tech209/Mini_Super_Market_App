import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:get/get_core/src/get_main.dart";
import "package:rironi_mini_mart/common/widgets/appbar/appbar.dart";
import "package:rironi_mini_mart/common/widgets/layouts/product_price_text.dart";
import "package:rironi_mini_mart/features/shop/screens/cart/widget/cart_items.dart";
import "package:rironi_mini_mart/features/shop/screens/checkout/checkout.dart";
import "package:rironi_mini_mart/utils/constants/sizes.dart";
import "package:rironi_mini_mart/utils/helpers/helper_functions.dart";


class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: TAppBar(title: Text('Cart', style: Theme
          .of(context)
          .textTheme
          .headlineSmall), showBackArrow: true),
      body: const Padding(
        padding: EdgeInsets.all(TSizes.defaultSpace),
        child: TCartItems(),
      ),

    //   checkout /pay button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: ElevatedButton(onPressed: ()=> Get.to(()=>const CheckoutScreen()), child: const Text('Pay KSH 245')),
      ),
    );
  }
}






