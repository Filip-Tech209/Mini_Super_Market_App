import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Assuming you are using GetX for Rx

class PageControllerManager extends GetxController {
  final PageController pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;

  void updatePageIndicator(int index) {
    currentPageIndex.value = index;
  }

  void dotNavigationClick(int index) {
    pageController.jumpToPage(index);
    currentPageIndex.value = index;
  }

  void nextPage() {
    if (currentPageIndex.value < 2) { // Assuming there are 3 pages
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
      currentPageIndex.value += 1;
    }
  }

  void skipPage() {
    pageController.jumpToPage(2); // Jump to the last page directly
    currentPageIndex.value = 2;
  }
}
