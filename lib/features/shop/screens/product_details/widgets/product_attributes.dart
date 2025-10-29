import 'package:flutter/material.dart';
import 'package:rironi_mini_mart/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:rironi_mini_mart/common/widgets/layouts/section_heading.dart';
import 'package:rironi_mini_mart/common/widgets/texts/product_title_text.dart';
import 'package:rironi_mini_mart/utils/constants/colors.dart';
import 'package:rironi_mini_mart/utils/constants/enums.dart';
import 'package:rironi_mini_mart/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/chips/choice_chip.dart';
import '../../../../../utils/constants/sizes.dart';

class TProductAttributes extends StatelessWidget {
  const TProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Column(
      children: [
        //   selected attributes pricing and description
        TRoundedContainer(
          padding: const EdgeInsets.all(TSizes.md),
          backgroundColor: dark ? TColors.primary : TColors.grey,
          child: Column(
            children: [
              //   Title, price, and stock status
              Row(
                children: [
                  const TSectionHeading(
                      title: 'Variations', showActionButton: false),
                  const SizedBox(width: TSizes.spaceBtwItems),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const TProductTitleText(
                              title: 'Price :',
                              productTextSize: TextSizes.small),
                          const SizedBox(width: TSizes.spaceBtwItems),
                          //   actual price
                          Text('KSH 255',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall!
                                  .apply(
                                      decoration: TextDecoration.lineThrough)),
                          const SizedBox(width: TSizes.spaceBtwItems),
                          // sale price
                          const TProductTitleText(
                              title: 'KSH 205',
                              productTextSize: TextSizes.small),
                        ],
                      ),

                      //   stock
                      Row(
                        children: [
                          const TProductTitleText(
                              title: 'Status: ',
                              productTextSize: TextSizes.small),
                          const SizedBox(width: TSizes.spaceBtwItems),
                          Text('in stock',
                              style: Theme.of(context).textTheme.titleMedium),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              //   variation description
              const TProductTitleText(
                title:
                    'Description of the product its designed to span multiple lines',
                productTextSize: TextSizes.small,
                maxLines: 4,
              )
            ],
          ),
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

        //   Attributes
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TSectionHeading(title: 'Colors', showActionButton: false,),
            const SizedBox(height: TSizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
                TChoiceChip(text: 'Green', selected :true, onSelected: (value){}),
                TChoiceChip(text: 'Blue', selected :false , onSelected: (value){}),
                TChoiceChip(text: 'Red', selected :false , onSelected: (value){}),
              ],
            )
          ],
        ),

        //   Quantity
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TSectionHeading(title: 'Quantity', showActionButton: false),
            const SizedBox(height: TSizes.spaceBtwItems / 2),
           Wrap(
             spacing: 8,
             children: [
               TChoiceChip(text: '1L', selected :true, onSelected: (value){},),
               TChoiceChip(text: '2L', selected :false, onSelected: (value){},),
               TChoiceChip(text: '5L', selected :false, onSelected: (value){},),
             ],
           )
          ],
        )
      ],
    );
  }
}


