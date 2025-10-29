
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:rironi_mini_mart/common/widgets/appbar/appbar.dart';
import 'package:rironi_mini_mart/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:rironi_mini_mart/common/widgets/layouts/grid_layout.dart';
import 'package:rironi_mini_mart/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:rironi_mini_mart/common/widgets/texts/section_heading.dart';
import 'package:rironi_mini_mart/features/shop/screens/brand/all_brands.dart';
import 'package:rironi_mini_mart/features/shop/screens/store/widgets/category_tab.dart';
import 'package:rironi_mini_mart/utils/constants/colors.dart';
import 'package:rironi_mini_mart/utils/constants/sizes.dart';
import 'package:rironi_mini_mart/utils/helpers/helper_functions.dart';

import '../../../../common/widgets/brands/brand_card.dart';
import '../../../../common/widgets/appbar/tabbar.dart';


class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: TAppBar(
          title:Text('Store', style: Theme.of(context).textTheme.headlineMedium),
          actions: [
            TCartCounterIcon(onPressed: (){}, iconColor: TColors.black,)
          ],
        ),

      //   ===============Body===============
      //   with both vertical and horizontal scrollable NESTED SCROLLVIEW

        body: NestedScrollView(headerSliverBuilder: (_, innerBoxIsScrolled){
          return[
            SliverAppBar(
              automaticallyImplyLeading: false,
              pinned: true,
              floating: true,
              backgroundColor: THelperFunctions.isDarkMode(context) ? TColors.black : TColors.white,
              expandedHeight: 440,


            //   make anything visible
              flexibleSpace: Padding(
                padding: const EdgeInsets.all(TSizes.defaultSpace),
                child: ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),

                  children: [
                  //   Search BAr
                    const SizedBox(height: TSizes.spaceBtwItems,),
                    const TSearchContainer(text: 'Search in Store', showBorder: true,showBackground: false,padding: EdgeInsets.zero,),
                    const SizedBox(height: TSizes.spaceBtwSections),


                  //   Featured brands / products
                    TSectionHeading(title: 'Featured Products', onPressed: ()=>Get.to(()=> const AllBrandsScreen())),
                    const SizedBox(height: TSizes.spaceBtwSections/1.5),

                  //   custom product
                    TGridLayout(itemCount: 4, mainAxisExtent: 80, itemBuilder: (_, index) {
                      return const TBrandCard(showBorder: false);
                    })

                  ],
                ),
              ),

            //   Tabs -----
              bottom: const TTabBar(
                tabs: [
                  Tab(child: Text('Foods')),
                  Tab(child: Text('Beverages')),
                  Tab(child: Text('House Hold Items')),
                  Tab(child: Text('Dairy')),
                  Tab(child: Text('Home Care')),

                ],
              ),

            ),
          ];
        },
        body:  const TabBarView(
          children: [
            TCategoryTab(),
            TCategoryTab(),
            TCategoryTab(),
            TCategoryTab(),
            TCategoryTab(),
         ],
        ),
      ),
      ),
    );
  }
}








