import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:rironi_mini_mart/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:rironi_mini_mart/utils/constants/colors.dart';
import 'package:rironi_mini_mart/utils/constants/sizes.dart';
import 'package:rironi_mini_mart/utils/helpers/helper_functions.dart';

class TOrderListItems extends StatelessWidget {
  const TOrderListItems({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return  ListView.separated(
      shrinkWrap: true,
      itemCount: 10,
      separatorBuilder: (_, __) => const SizedBox(height: TSizes.spaceBtwItems),
      itemBuilder: (_, index)=> TRoundedContainer(
        showBorder: true,
        padding: EdgeInsets.all(TSizes.md),
        backgroundColor: dark? TColors.dark: TColors.light,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
              //   icon
                const Icon(Iconsax.ship),
                const SizedBox(width: TSizes.spaceBtwItems/2),

              //   status and date
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Processing',
                        style: Theme.of(context).textTheme.bodyLarge!.apply(color: TColors.primary, fontWeightDelta: 1),
                      ),
                      Text('12 Aug 2024', style: Theme.of(context).textTheme.headlineSmall),
                    ],
                  ),
                ),

              //   another icon
                IconButton(onPressed: (){}, icon: const Icon(Iconsax.arrow_right_34, size: TSizes.iconSm))
              ],
            ),

            // row 2
            const SizedBox(width: TSizes.spaceBtwItems),

            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      //   icon
                      const Icon(Iconsax.ship),
                      const SizedBox(width: TSizes.spaceBtwItems/2),

                      //   status and date
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Order', style: Theme.of(context).textTheme.labelMedium),
                            Text('[#256f2]', style: Theme.of(context).textTheme.titleMedium),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      //   icon
                      const Icon(Iconsax.ship),
                      const SizedBox(width: TSizes.spaceBtwItems/2),

                      //   status and date
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Shipping Date', style: Theme.of(context).textTheme.labelMedium),
                            Text('12 Aug 2024', style: Theme.of(context).textTheme.titleMedium),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            )
          ],
        ),
      ),
    );
  }
}
