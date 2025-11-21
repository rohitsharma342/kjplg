import 'package:get/get.dart';

class AppController extends GetxController {
  var currentIndex = 0.obs;
  var notificationCount = 3.obs;

  void changeTabIndex(int index) {
    currentIndex.value = index;
  }

  void clearNotifications() {
    notificationCount.value = 0;
  }
}