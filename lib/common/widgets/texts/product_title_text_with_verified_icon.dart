import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:rironi_mini_mart/common/widgets/texts/product_title_text.dart';
import 'package:rironi_mini_mart/utils/constants/enums.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class TProductTitleWithVerifiedIcon extends StatelessWidget {
  const TProductTitleWithVerifiedIcon({
    super.key,
    required this.title,
    this.maxLines = 1,
    this.textColor,
    this.iconColor =TColors.primary,
    this.textAlign =TextAlign.center,
    this.productTextSize = TextSizes.small,
  });

  final String title;
  final int maxLines;
  final Color? textColor, iconColor;
  final TextAlign? textAlign;
  final TextSizes productTextSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: TProductTitleText(
            title: title,
            color: textColor,
            maxLines: maxLines,
            textAlign: textAlign,
            productTextSize: productTextSize,
          ),
        ),
        const SizedBox(width: TSizes.xs), //spacer
        Icon(
          Iconsax.verify5,
          color: iconColor,
          size: TSizes.iconXs,
        )
      ],
    );
  }
}
