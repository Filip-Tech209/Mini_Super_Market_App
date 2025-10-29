import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:rironi_mini_mart/common/widgets/layouts/product_price_text.dart';
import 'package:rironi_mini_mart/common/widgets/texts/product_title_text.dart';
import 'package:rironi_mini_mart/common/widgets/texts/product_title_text_with_verified_icon.dart';
import 'package:rironi_mini_mart/utils/constants/colors.dart';
import 'package:rironi_mini_mart/utils/constants/sizes.dart';
import 'package:rironi_mini_mart/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../../utils/constants/enums.dart';

class TProductMetaData extends StatelessWidget {
  const TProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = THelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //   price and Sale Price
        Row(
          children: [
            //   sale Tag
            TRoundedContainer(
              radius: TSizes.sm,
              padding: const EdgeInsets.symmetric(
                  horizontal: TSizes.sm, vertical: TSizes.xs),
              backgroundColor: TColors.secondary.withOpacity(0.8),
              child: Text('25%',
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .apply(color: TColors.black)),
            ),
            const SizedBox(width: TSizes.spaceBtwItems),
            //   Price

            Text('KSH 280',
                style: Theme.of(context)
                    .textTheme
                    .labelSmall!
                    .apply(decoration: TextDecoration.lineThrough)),
            const SizedBox(width: TSizes.spaceBtwItems),
            const TProductPriceText(price: '225', isLarge: true),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems / 1.5),

        //   Title
        const TProductTitleText(
            title: 'Rina Cooking Oil', productTextSize: TextSizes.large),
        const SizedBox(height: TSizes.spaceBtwItems / 1.5),

        //   Stock Status
        Row(
          children: [
            const TProductTitleText(
                title: 'Status', productTextSize: TextSizes.large),
            const SizedBox(width: TSizes.spaceBtwItems),
            Text('In Stock', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems / 1.5),
        //   Brand

        const Row(
          children: [
            Icon(Iconsax.bag_tick4, color: Colors.green, size: 24),
            // TCirc m,ularImage(
            //   image: Iconsax.bag_23,
            //   width: 23,
            //   height: 32,
            //   overlayColor: darkMode ? TColors.white : TColors.black,
            // ),
            TProductTitleWithVerifiedIcon(
                title: 'Cooking Oil', productTextSize: TextSizes.medium),
          ],
        )
      ],
    );
  }
}
