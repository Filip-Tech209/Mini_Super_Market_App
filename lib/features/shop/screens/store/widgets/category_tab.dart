import 'package:flutter/material.dart';
import 'package:rironi_mini_mart/common/widgets/layouts/grid_layout.dart';
import 'package:rironi_mini_mart/common/widgets/layouts/section_heading.dart';
import 'package:rironi_mini_mart/common/widgets/products/products_card/product_card_vertical.dart';

import '../../../../../common/widgets/brands/brand_show_case.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';

class TCategoryTab extends StatelessWidget {
  const TCategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children:[
        Padding(
            padding: const EdgeInsets.all(TSizes.defaultSpace),
            child: Column(
                children: [
                  //   brands
                  const TBrandShowcase(images: [TImages.cookingOil2, TImages.cookingOil2, TImages.cookingOil2]),
                  const TBrandShowcase(images: [TImages.cookingOil2, TImages.cookingOil2, TImages.cookingOil2]),

                  const SizedBox(height: TSizes.spaceBtwItems),

                  //   ==products
                  TSectionHeading(title: 'You might need' ,showActionButton: true, onPressed: (){}),
                  const SizedBox(height: TSizes.spaceBtwItems),

                  TGridLayout(itemCount: 4, itemBuilder: (_,index) =>const TProductCardVertical()),
                  const SizedBox(height: TSizes.spaceBtwItems),

                ]
            )
        ),
      ]
    );
  }
}
