import 'package:get/get.dart';

class NavigationController extends GetxController {
  static const String navId = 'navigation_bar';

  int currentIndex = 2;

  void changeTab(int index) {
    currentIndex = index;
    update([navId]);
  }
}
