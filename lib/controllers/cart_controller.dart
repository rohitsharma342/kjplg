import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartController extends GetxController {
  var cartItems = <CartItem>[].obs;
  var totalAmount = 0.0.obs;
  var itemCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    ever(cartItems, (_) => calculateTotal());
  }

  void addToCart(Product product, {int quantity = 1}) {
    if (!product.inStock) {
      Get.snackbar(
        'Error',
        'Product is out of stock',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    int existingIndex = cartItems.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex >= 0) {
      cartItems[existingIndex].quantity += quantity;
      cartItems.refresh();
    } else {
      cartItems.add(CartItem(product: product, quantity: quantity));
    }

    Get.snackbar(
      'Success',
      'Product added to cart',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
    );
  }

  void removeFromCart(String productId) {
    cartItems.removeWhere((item) => item.product.id == productId);
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }

    int index = cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      cartItems[index].quantity = quantity;
      cartItems.refresh();
    }
  }

  void clearCart() {
    cartItems.clear();
  }

  void calculateTotal() {
    totalAmount.value = cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
    itemCount.value = cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  bool get isEmpty => cartItems.isEmpty;
  
  void checkout() {
    if (isEmpty) {
      Get.snackbar(
        'Error',
        'Your cart is empty',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.dialog(
      AlertDialog(
        title: const Text('Order Confirmed'),
        content: Text('Your order of \$${totalAmount.value.toStringAsFixed(2)} has been placed successfully!'),
        actions: [
          TextButton(
            onPressed: () {
              clearCart();
              Get.back();
              Get.back();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}