import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:rironi_mini_mart/utils/constants/colors.dart';
import 'package:rironi_mini_mart/utils/helpers/helper_functions.dart';

import '../../common/widgets/loaders/animation_loader.dart';

//class for managing full screen loading dialog
class TFullScreenLoader {
//   open a full screen loading dialog with a given text and animation
// this method dont return anything

// parameters
  // = text: the text to be displayed
  // = animation: the lottie animation to be shown

  static void openLoadingDialog(String text, String animation) {
    showDialog(
      context: Get.overlayContext!, //use this for overlay dialogs,
      barrierDismissible: false, //cannot be dismissed

      builder: (_) =>
          PopScope(
            canPop: false,
            child: Container(
              color: THelperFunctions.isDarkMode(Get.context!)
                  ? TColors.dark
                  : TColors.white,
              width: double.infinity,
              height: double.infinity,
              child: Column(
                children: [
                  const SizedBox(height: 250),
                  TAnimationLoaderWidget(text: text, animation: animation),
                ],
              ),
            ),

          ),
    );
  }


//stop the currently open loading dialog
//this method dont return anything
static stopLoading(){
    Navigator.of(Get.overlayContext!).pop(); //close the dialog using navigator
}

}
