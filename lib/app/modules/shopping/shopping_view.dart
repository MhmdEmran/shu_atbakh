// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/kitchen_state_service.dart';
import '../../theme/app_theme.dart';
import 'shopping_controller.dart';

/// Shopping list screen grouped by category with one-tap transfer to pantry.
class ShoppingView extends GetView<ShoppingController> {
  const ShoppingView({super.key});

  @override
  Widget build(BuildContext context) {
    final kitchen = Get.find<KitchenStateService>();

    return SafeArea(
      child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'قائمة المشتريات',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          Text(
                            'علّم ما اشتريته لتنقله مباشرة إلى مطبخك',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Obx(() {
                      if (controller.boughtCount == 0) {
                        return const SizedBox.shrink();
                      }
                      return TextButton(
                        onPressed: kitchen.clearBoughtShoppingItems,
                        child: const Text(
                          'مسح المشتراة',
                          style: TextStyle(color: AppTheme.missingAmber),
                        ),
                      );
                    }),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: TextField(
                        controller: controller.addTextController,
                        onSubmitted: (_) => controller.addManualItem(),
                        decoration: const InputDecoration(
                          hintText: 'أضف غرضاً يدوياً (مثل: خبز، طحينة...)',
                          prefixIcon: Icon(Icons.add_circle_outline, color: AppTheme.primary),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: controller.addManualItem,
                      child: const Text('إضافة'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: Obx(() {
              final grouped = controller.groupedItems;
              if (grouped.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(
                          Icons.shopping_basket_outlined,
                          size: 50,
                          color: AppTheme.textMuted,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'قائمة المشتريات فارغة',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'يمكنك إضافة نواقص أي وصفة بضغطة زر من صفحة الوصفة',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                );
              }

              final categories = grouped.keys.toList();
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                itemCount: categories.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (_, index) {
                  final category = categories[index];
                  final items = grouped[category]!;
                  return Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Icon(category.icon, size: 18, color: category.accentColor),
                            const SizedBox(width: 8),
                            Text(
                              category.labelAr,
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ...items.map((item) {
                          return InkWell(
                            onTap: () => kitchen.toggleShoppingBought(item.id),
                            borderRadius: BorderRadius.circular(10),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                children: <Widget>[
                                  Checkbox(
                                    value: item.isBought,
                                    activeColor: AppTheme.availableGreen,
                                    onChanged: (_) =>
                                        kitchen.toggleShoppingBought(item.id),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          item.nameAr,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: item.isBought
                                                ? AppTheme.textMuted
                                                : AppTheme.textPrimary,
                                            decoration: item.isBought
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                          ),
                                        ),
                                        if (item.quantityLabelAr.isNotEmpty)
                                          Text(
                                            item.quantityLabelAr,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: AppTheme.textSecondary,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      size: 18,
                                      color: AppTheme.textMuted,
                                    ),
                                    onPressed: () =>
                                        kitchen.removeShoppingItem(item.id),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  );
                },
              );
            }),
          ),

          Obx(() {
            final bought = controller.boughtCount;
            if (bought == 0) return const SizedBox.shrink();
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: const BoxDecoration(
                color: AppTheme.surface,
                border: Border(top: BorderSide(color: AppTheme.border)),
              ),
              child: ElevatedButton.icon(
                onPressed: controller.moveBoughtToPantry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.availableGreen,
                ),
                icon: const Icon(Icons.kitchen_outlined, size: 18),
                label: Text('انقل المشتراة إلى مطبخي ($bought)'),
              ),
            );
          }),
        ],
      ),
    );
  }
}
