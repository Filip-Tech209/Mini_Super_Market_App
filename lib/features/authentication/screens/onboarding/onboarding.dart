import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:get/get_core/src/get_main.dart";
import "package:rironi_mini_mart/features/authentication/screens/onboarding/widgets/onboarding_dot_navigation.dart";
import "package:rironi_mini_mart/features/authentication/screens/onboarding/widgets/onboarding_nextbtn.dart";
import "package:rironi_mini_mart/features/authentication/screens/onboarding/widgets/onboarding_page.dart";
import "package:rironi_mini_mart/features/authentication/screens/onboarding/widgets/onboarding_skip.dart";
import "package:rironi_mini_mart/utils/constants/image_strings.dart";

import "../../../../utils/constants/text_strings.dart";
import "../../controllers/onboarding/onboarding_controller.dart";


class OnBoardingScreen extends StatelessWidget{
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context){
    final controller = Get.put(OnBoardingController());
    return Scaffold(
      body: Stack(
        children: [
        //   Horizontal scrollable
         PageView(
           controller: controller.pageController,
           onPageChanged: controller.updatePageIndicator,
           children: const [
             onBoardingPage(
               image: TImages.onBoardingImage1,
               title: TTexts.onBoardingTitle1,
               subtitle: TTexts.onBoardingSubTitle1,
             ),

             onBoardingPage(
               image: TImages.onBoardingImage2,
               title: TTexts.onBoardingTitle2,
               subtitle: TTexts.onBoardingSubTitle2,
             ),

             onBoardingPage(
               image: TImages.onBoardingImage3,
               title: TTexts.onBoardingTitle3,
               subtitle: TTexts.onBoardingSubTitle3,
             ),
           ],
         ),

        //   skip Button
          const onBoardingSkip(),

        //   Dot Navigation smooth page indicator
          const OnBoardingDotNavigation(),

        //   Circular button
          const OnBoardingNextButton(),

        ],
      )
    );
  }
}




