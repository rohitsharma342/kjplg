import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/user.dart';
import '../models/order.dart';
import '../services/static_data.dart';

class UserController extends GetxController {
  var currentUser = Rx<User?>(null);
  var orderHistory = <Order>[].obs;
  var isLoggedIn = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() {
    currentUser.value = StaticData.currentUser;
    orderHistory.value = StaticData.orderHistory;
  }

  void updateProfile(String name, String email) {
    if (currentUser.value != null) {
      currentUser.value = currentUser.value!.copyWith(
        name: name,
        email: email,
      );
      
      Get.snackbar(
        'Success',
        'Profile updated successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              isLoggedIn.value = false;
              currentUser.value = null;
              orderHistory.clear();
              Get.back();
              Get.snackbar(
                'Success',
                'Logged out successfully',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  String getOrderStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }
}