// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/kitchen_models.dart';
import '../../services/kitchen_state_service.dart';

/// Controls the persistent Shopping List ("المشتريات") screen.
class ShoppingController extends GetxController {
  final KitchenStateService _kitchen = Get.find<KitchenStateService>();
  final TextEditingController addTextController = TextEditingController();

  Map<PantryCategory, List<ShoppingItem>> get groupedItems {
    final grouped = <PantryCategory, List<ShoppingItem>>{};
    for (final cat in PantryCategory.values) {
      grouped[cat] = <ShoppingItem>[];
    }
    for (final item in _kitchen.shoppingItems) {
      grouped[item.category]!.add(item);
    }
    grouped.removeWhere((_, list) => list.isEmpty);
    return grouped;
  }

  int get boughtCount => _kitchen.shoppingItems.where((e) => e.isBought).length;

  void addManualItem() {
    final text = addTextController.text.trim();
    if (text.isEmpty) return;
    _kitchen.addCustomShoppingItem(text);
    addTextController.clear();
  }

  void moveBoughtToPantry() {
    final moved = _kitchen.moveBoughtItemsToPantry();
    Get.snackbar(
      'تم التحديث',
      moved > 0
          ? 'نُقلت الأغراض المشتراة إلى مطبخي وتم تحديث الوصفات.'
          : 'تمت إزالة الأغراض المشتراة من القائمة.',
      margin: const EdgeInsets.all(12),
    );
  }

  @override
  void onClose() {
    addTextController.dispose();
    super.onClose();
  }
}
