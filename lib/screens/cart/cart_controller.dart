import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/cart_model.dart';
import '../../services/hive_service.dart';
import '../../services/auth_service.dart';

class CartController extends GetxController {
  var cartItems = <CartModel>[].obs;
  var totalQty = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  void loadCart() async {
    final String currentUser = await AuthService.getUsername() ?? '';
    cartItems.value = HiveService.getCartByUsername(currentUser);
    _calculateTotalQty();
  }

  void _calculateTotalQty() {
    int total = 0;
    for (final item in cartItems) {
      total += item.qty;
    }
    totalQty.value = total;
  }

  void incrementQty(int index) async {
    final String currentUser = await AuthService.getUsername() ?? '';
    final List<dynamic> keys = HiveService.getCartKeysByUsername(currentUser);
    final dynamic hiveKey = keys[index];
    final int newQty = cartItems[index].qty + 1;

    await HiveService.updateQty(hiveKey, newQty);
    loadCart();
  }

  void decrementQty(int index) async {
    if (cartItems[index].qty <= 1) return;

    final String currentUser = await AuthService.getUsername() ?? '';
    final List<dynamic> keys = HiveService.getCartKeysByUsername(currentUser);
    final dynamic hiveKey = keys[index];
    final int newQty = cartItems[index].qty - 1;

    await HiveService.updateQty(hiveKey, newQty);
    loadCart();
  }

  void deleteItem(int index) {
    Get.defaultDialog(
      title: 'Hapus Item',
      middleText: 'Yakin ingin menghapus item ini dari keranjang?',
      textConfirm: 'Ya, Hapus',
      textCancel: 'Batal',
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () async {
        final String currentUser = await AuthService.getUsername() ?? '';
        final List<dynamic> keys = HiveService.getCartKeysByUsername(currentUser);
        final dynamic hiveKey = keys[index];

        await HiveService.deleteCartItem(hiveKey);
        Get.back();
        loadCart();
        Get.snackbar('Berhasil', 'Item dihapus dari keranjang');
      },
    );
  }
}
