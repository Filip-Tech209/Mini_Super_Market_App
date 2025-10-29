import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:get/get_core/src/get_main.dart";
import "package:iconsax/iconsax.dart";
import "package:readmore/readmore.dart";
import "package:rironi_mini_mart/common/widgets/layouts/section_heading.dart";
import "package:rironi_mini_mart/features/shop/screens/product_details/widgets/bottom_add_to_cart.dart";
import "package:rironi_mini_mart/features/shop/screens/product_details/widgets/product_attributes.dart";
import "package:rironi_mini_mart/features/shop/screens/product_details/widgets/product_detail_image_slider.dart";
import "package:rironi_mini_mart/features/shop/screens/product_details/widgets/product_meta_data.dart";
import "package:rironi_mini_mart/features/shop/screens/product_details/widgets/rating_share_widget.dart";
import "package:rironi_mini_mart/features/shop/screens/product_reviews/product_reviews.dart";
import "package:rironi_mini_mart/utils/constants/sizes.dart";
import "package:rironi_mini_mart/utils/helpers/helper_functions.dart";

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return   Scaffold(
      bottomNavigationBar: const TBottomAddToCart(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //   1-Product Image Slider
            TProductImageSlider(),

            //   2-Product Details
            Padding(
              padding: EdgeInsets.only(right: TSizes.defaultSpace, left: TSizes.defaultSpace, bottom: TSizes.defaultSpace),
              child: Column(
                children: [
                //   Rating & share
                  TRatingAndShare(),
                //   Price Title stock and brand,
                  TProductMetaData(),
                //   Attribute, - for multiple variations
                  SizedBox(height: TSizes.spaceBtwItems),
                  TProductAttributes(),

                //   check button,
                  SizedBox(height: TSizes.spaceBtwSections),
                SizedBox(width: double.infinity, child: ElevatedButton(onPressed: (){}, child: Text('Checkout'))),


                //   Description,
                  SizedBox(height: TSizes.spaceBtwSections),
                  const TSectionHeading(title: 'Description', showActionButton: false),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  ReadMoreText(
                    'This is a readmore section for accomdating the product description. Offcourse it spans a lot of lines,'
                        'Offcourse it spans a lot of lines, Offcourse it spans a lot of lines',
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: 'Show more',
                    trimExpandedText: 'Less',
                    moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),


                //   Reviews
                  const Divider(),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                     const TSectionHeading(title: 'Reviews(199)',showActionButton: false,),
                      IconButton(icon: const Icon(Iconsax.arrow_right_3, size:18), onPressed: ()=> Get.to(()=>const ProductReviewsScreen()))
                    ],
                  ),
                  const SizedBox(height: TSizes.spaceBtwSections),

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}



