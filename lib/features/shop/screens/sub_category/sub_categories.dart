import 'package:flutter/material.dart';
import 'package:rironi_mini_mart/common/widgets/appbar/appbar.dart';
import 'package:rironi_mini_mart/common/widgets/images/rounded_image.dart';
import 'package:rironi_mini_mart/common/widgets/layouts/section_heading.dart';
import 'package:rironi_mini_mart/common/widgets/products/products_card/product_card_horizontal.dart';

import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: const TAppBar(title: Text('Cooking Oil'),showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
            //   Banner
              const TRoundedImage(width: double.infinity, height: null, imageUrl: TImages.promoBanner1,applyImageRadius: true),
              const SizedBox(height: TSizes.spaceBtwItems),

            //   Sub categories
              Column(
                children: [
                //   Heading
                  TSectionHeading(title: 'Cooking Oil', onPressed: (){}),
                  const SizedBox(height: TSizes.spaceBtwItems/2),

                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                        itemCount: 4,
                        scrollDirection: Axis.horizontal,
                        separatorBuilder: (context, index)=> const SizedBox(width: TSizes.spaceBtwItems),
                        itemBuilder: (context, index) => const TProductCardHorizontal()
                    ),
                  ),

                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
