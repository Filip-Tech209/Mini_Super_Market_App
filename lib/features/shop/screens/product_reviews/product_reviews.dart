import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax/iconsax.dart';
import 'package:rironi_mini_mart/common/widgets/appbar/appbar.dart';
import 'package:rironi_mini_mart/features/shop/screens/product_reviews/widgets/progress_indicator_and_rating.dart';
import 'package:rironi_mini_mart/features/shop/screens/product_reviews/widgets/rating_progress_indicator.dart';
import 'package:rironi_mini_mart/features/shop/screens/product_reviews/widgets/user_review_card.dart';
import 'package:rironi_mini_mart/utils/constants/colors.dart';
import 'package:rironi_mini_mart/utils/constants/enums.dart';
import 'package:rironi_mini_mart/utils/device/device_utility.dart';

import '../../../../common/widgets/products/ratings/rating_indicator.dart';
import '../../../../utils/constants/sizes.dart';

class ProductReviewsScreen extends StatelessWidget {
  const ProductReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
    //   AppBar
      appBar: const TAppBar(title: Text('Reviews & Ratings'),showBackArrow: true,),
      //   AppBar
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Ratings and Reviews are verified and got from people who use the same type of product that u use'),
            const SizedBox(height: TSizes.spaceBtwItems),

          //   Overall Product Rations
            const TOverallProductRating(),
            const TRatingBarIndicator(rating: 3.5),
            Text('12, 611', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: TSizes.spaceBtwSections),

          //   user Reviews List
            const UserReviewCard(),
            const UserReviewCard(),
            const UserReviewCard(),

          ],
        ),
      ),
    );
  }
}





