import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:rironi_mini_mart/common/styles/spacing_styles.dart';
import 'package:rironi_mini_mart/features/authentication/screens/login/widgets/login_form.dart';
import 'package:rironi_mini_mart/features/authentication/screens/login/widgets/login_header.dart';
import 'package:rironi_mini_mart/utils/constants/colors.dart';
import 'package:rironi_mini_mart/utils/constants/sizes.dart';
import 'package:rironi_mini_mart/utils/helpers/helper_functions.dart';

import '../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../common/widgets/login_signup/social_Buttons.dart';
import '../../../../utils/constants/text_strings.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
            padding: TSpacingStyle.paddingWithAppBArHeight,
          child: Column(
            children: [
            //   logo, title,subtitle
              const TLoginHeader(),

            //   //////form
              const TLoginForm(),

            //   Dividers
              TFormDivider(dividerText: TTexts.orSignInWith.capitalize),
              const SizedBox(height: TSizes.spaceBtwSections),

            //   footer
              const TSocialButtons()
            ],
          ),
        ),
      ),
    );
  }
}








