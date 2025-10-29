import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:rironi_mini_mart/common/widgets/appbar/appbar.dart';
import 'package:rironi_mini_mart/common/widgets/icons/t_circular_icon.dart';
import 'package:rironi_mini_mart/common/widgets/layouts/grid_layout.dart';
import 'package:rironi_mini_mart/common/widgets/products/products_card/product_card_vertical.dart';
import 'package:rironi_mini_mart/features/shop/screens/home/widgets/home.dart';

import '../../../../utils/constants/sizes.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        title: Text('Wishlist', style: Theme.of(context).textTheme.headlineMedium),
        actions: [
          TCircularIcon(icon: Iconsax.add, onPressed: ()=> Get.to(const HomeScreen())),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              TGridLayout(itemCount: 4, itemBuilder: (_,index) => const TProductCardVertical())
            ],
          ),
        ),
      ),
    );
  }
}
