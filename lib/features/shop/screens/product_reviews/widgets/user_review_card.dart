import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
import 'package:rironi_mini_mart/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:rironi_mini_mart/common/widgets/products/ratings/rating_indicator.dart';
import 'package:rironi_mini_mart/utils/constants/image_strings.dart';
import 'package:rironi_mini_mart/utils/constants/sizes.dart';
import 'package:rironi_mini_mart/utils/helpers/helper_functions.dart';

import '../../../../../utils/constants/colors.dart';

class UserReviewCard extends StatelessWidget {
  const UserReviewCard({Key? key }): super(key:key);

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const CircleAvatar(backgroundImage: AssetImage(TImages.user)),
                const SizedBox(width: TSizes.spaceBtwItems),
                Text('Philip Marcus', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            IconButton(onPressed:(){}, icon: const Icon(Icons.more_vert)),
          ],
        ),

        const SizedBox(height: TSizes.spaceBtwItems),

      //   Review
        Row(
          children: [
            const TRatingBarIndicator(rating: 4),
            const SizedBox(width: TSizes.spaceBtwItems),
            Text('12 Aug 2024', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),

        const SizedBox(height: TSizes.spaceBtwItems),

        const ReadMoreText(
            'The User Interface of the app is quite intuitive. I was able to navigate and place purchases seamlessly. Great Job!',
          trimLines: 2,
          trimMode: TrimMode.Line,
          trimExpandedText: 'show less',
          trimCollapsedText: 'show more',
          moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: TColors.primary),
          lessStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: TColors.primary),
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

      //   Company Review
        TRoundedContainer(
          backgroundColor: dark ? TColors.darkerGrey: TColors.grey,
          child: Padding(
              padding: const EdgeInsets.all(TSizes.md),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Rironi Minimart', style: Theme.of(context).textTheme.titleMedium),
                    Text('12 Aug 2024', style: Theme.of(context).textTheme.bodyMedium),

                  ],
                ),

                const SizedBox(height: TSizes.spaceBtwItems),

                const ReadMoreText(
                  'The User Interface of the app is quite intuitive. I was able to navigate and place purchases seamlessly. Great Job!',
                  trimLines: 2,
                  trimMode: TrimMode.Line,
                  trimExpandedText: 'show less',
                  trimCollapsedText: 'show more',
                  moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: TColors.primary),
                  lessStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: TColors.primary),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: TSizes.spaceBtwSections),

      ],
    );
  }
}
