import 'package:flutter/material.dart';
import 'package:rironi_mini_mart/utils/constants/enums.dart';

class TProductTitleText extends StatelessWidget {
  const TProductTitleText({
    super.key,
    required this.title,
    this.smallSize = false,
    this.maxLines = 2,
    this.textAlign = TextAlign.left,
    this.color,
    required this.productTextSize
  });

  final String title;
  final Color? color;
  final bool smallSize;
  final int maxLines;
  final TextAlign? textAlign;
  final TextSizes productTextSize ;


  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      overflow: TextOverflow.ellipsis,
      maxLines: maxLines,
      textAlign: textAlign,
      style: productTextSize == TextSizes.small
          ? Theme.of(context).textTheme.labelMedium!.apply(color: color)
          : productTextSize == TextSizes.large
              ? Theme.of(context).textTheme.titleLarge!.apply(color: color)
              : Theme.of(context).textTheme.titleLarge!.apply(color: color),
    );
  }
}
