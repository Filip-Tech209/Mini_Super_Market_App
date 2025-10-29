import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rironi_mini_mart/common/widgets/login_signup/form_divider.dart';
import 'package:rironi_mini_mart/common/widgets/login_signup/social_Buttons.dart';
import 'package:rironi_mini_mart/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:rironi_mini_mart/utils/constants/sizes.dart';
import 'package:rironi_mini_mart/utils/constants/text_strings.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            //   title
              Text(TTexts.signupTitle, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: TSizes.spaceBtwSections),
              
            //   form
              const TSignupForm(),
            //   divider
              const SizedBox(height:TSizes.spaceBtwSections),

              TFormDivider(dividerText: TTexts.orSignUpWith.capitalize!),
            //   Social buttons
              const SizedBox(height:TSizes.spaceBtwSections),

              const TSocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}


