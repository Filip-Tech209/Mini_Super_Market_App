import 'package:flutter/material.dart';
import 'package:rironi_mini_mart/utils/constants/sizes.dart';

import '../../../../utils/constants/colors.dart';

class TRoundedContainer extends StatelessWidget {
  const TRoundedContainer({
    super.key,
    this.child,
    this.width ,
    this.height,
    this.radius =TSizes.cardRadiusLg,
    this.padding ,
    this.backgroundColor = TColors.white,
    this.margin,
    this.showBorder=false,
    this.borderColor =TColors.borderPrimary,
  });

  // variable to make circular responsive
  final double? width;
  final double? height;
  final double radius;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final Widget? child;
  final Color backgroundColor;
  final Color borderColor;
  final bool showBorder;



  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: backgroundColor,
        border: showBorder ? Border.all(color: borderColor): null,
      ),
      child: child,
    );
  }
}
