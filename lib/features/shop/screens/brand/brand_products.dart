import 'package:flutter/material.dart';
import 'package:rironi_mini_mart/common/widgets/brands/brand_card.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/products/sortable/sortable_products.dart';
import '../../../../utils/constants/sizes.dart';

class BrandProducts extends StatelessWidget {
  const BrandProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
        appBar:
        TAppBar(title: Text('Brand_Name'), showBackArrow: false),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(TSizes.defaultSpace),
            child: Column(
              children: [
              //   Brand Detail
                TBrandCard(showBorder: true),
                SizedBox(height: TSizes.spaceBtwItems),
                TSortableProducts(),
              ],
            ),
          ),

        )
    );
  }
}
