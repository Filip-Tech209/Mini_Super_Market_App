import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:rironi_mini_mart/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:rironi_mini_mart/features/shop/screens/cart/widget/cart_items.dart';
import 'package:rironi_mini_mart/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:rironi_mini_mart/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:rironi_mini_mart/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:rironi_mini_mart/utils/constants/sizes.dart';
import 'package:rironi_mini_mart/utils/helpers/helper_functions.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/products/cart/coupon_widget.dart';
import '../../../../common/widgets/success_screen/success_screen.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: TAppBar(
          showBackArrow: true,
          title: Text('Order Review',
              style: Theme.of(context).textTheme.headlineSmall)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              //   items in cart
              const TCartItems(showAddRemoveButtons: false),
              const SizedBox(height: TSizes.spaceBtwSections),

              //   coupon text field
              const TCouponCode(),
              const SizedBox(height: TSizes.spaceBtwSections),

              //   Billing Section
              TRoundedContainer(
                showBorder: true,
                padding: const EdgeInsets.all(TSizes.md),
                backgroundColor: dark ? TColors.black : TColors.white,
                child: const Column(
                  children: [
                    //   pricing
                    TBillingAmountSection(),
                    SizedBox(height: TSizes.spaceBtwSections),

                    //   divider
                    Divider(),
                    SizedBox(height: TSizes.spaceBtwSections / 2),

                    //   Payment Methods
                    TBillingPaymentSection(),
                    SizedBox(height: TSizes.spaceBtwSections),

                    //   Address
                    TBillingAddressSection()
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: ElevatedButton(
            onPressed: () => Get.to(() => SuccessScreen(
                  image: TImages.paymentSuccessful,
                  title: "Payment Success!",
                  subTitle: 'Your item will be shipped soon',
              onPressed: ()=> Get.offAll(()=> const NavigationMenu()),
                )),
            child: const Text('Pay KSH 245')),
      ),
    );
  }
}
