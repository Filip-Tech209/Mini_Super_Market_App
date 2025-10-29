import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:rironi_mini_mart/common/widgets/products/products_card/product_card_vertical.dart';
import 'package:rironi_mini_mart/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:rironi_mini_mart/utils/constants/colors.dart';
import 'package:rironi_mini_mart/utils/constants/image_strings.dart';
import 'package:rironi_mini_mart/utils/constants/sizes.dart';

import '../../../../../common/widgets/custom_shapes/containers/primary_header_container.dart';
import '../../../../../common/widgets/custom_shapes/containers/search_container.dart';

import '../../../../../common/widgets/layouts/grid_layout.dart';
import '../../../../../common/widgets/texts/section_heading.dart';
import '../../all_products/all_products.dart';
import 'home_appbar.dart';
import 'home_categories.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body: SingleChildScrollView(
            child: Column(
      children: [
        // header
       const TPrimaryHeaderContainer(
          child: Column(
            children: [
              // AppBar
              THomeAppBar(),
              SizedBox(height: TSizes.spaceBtwSections),
              //spacer

              //   ---SearchBar-----
              TSearchContainer(text: 'Search in Store'),
              // you can pass desired icon to override the default
              SizedBox(height: TSizes.spaceBtwSections),
              //spacer

              //   ----categories----
              Padding(
                padding: EdgeInsets.only(left: TSizes.defaultSpace),
                child: Column(
                  children: [
                    // HEADING
                    TSectionHeading(
                      title: 'Popular Categories',
                      showActionButton: false,
                      textColor: TColors.white,
                    ),
                    SizedBox(height: TSizes.spaceBtwItems), //spacer

                    //   scrollable categories
                    THomeCategories(),
                  ],
                ),
              ),
              SizedBox(height: TSizes.spaceBtwSections,),
            ],
          ),
        ),

        //  =====BODY HERE====
        Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              // promo slider
              const TPromoSlider(
                banners: [
                  TImages.promoBanner1, TImages.promoBanner2
                ],
              ),
              const SizedBox(height: TSizes.spaceBtwSections),


            // -----heading -------
              TSectionHeading(title: 'Popular Products', onPressed: ()=>Get.to(()=> const AllProducts()),),
              const SizedBox(height: TSizes.spaceBtwItems),
            //   popular products
              TGridLayout(itemCount: 2, itemBuilder: (_,index)=> const TProductCardVertical()),
              // TProductCardVertical(),
            ],
          )
        )
      ],
    )));
  }
}





