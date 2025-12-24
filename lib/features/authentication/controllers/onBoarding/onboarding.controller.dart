import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../screens/login/login.dart';

class OnBoardingController extends GetxController{
  static OnBoardingController get instance => Get.find();

  ///variables
  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;

  ///update current index when page is scrolled
  void updatePageIndicator(index) => currentPageIndex.value = index;

  ///jump to the specific dot selected page
  void dotNavigationClick(index) {
    currentPageIndex.value = index;
    pageController.jumpTo(index);
  }

  ///update current index and jump to next page
  void nextPage() {
      if(currentPageIndex.value == 2){
        final storage = GetStorage();
        storage.write('IsFirstTime', false);
        Get.to(LoginScreen());
      } else{
        int page = currentPageIndex.value + 1;
        pageController.jumpToPage(page);
      }
    }


  ///update current index and jump to last page
  void skipPage() {
    currentPageIndex.value = 2;
    pageController.animateToPage(2,
    duration: Duration(milliseconds: 300),
    curve: Curves.easeInOut);
  }
}