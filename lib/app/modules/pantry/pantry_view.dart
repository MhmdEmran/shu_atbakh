// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/seed_data.dart';
import '../../services/kitchen_state_service.dart';
import '../../theme/app_theme.dart';
import 'pantry_controller.dart';

/// Pantry tab ("شو عندك بالثلاجة") with presets, categorized ingredient chips, and sticky CTA.
class PantryView extends GetView<PantryController> {
  const PantryView({super.key});

  @override
  Widget build(BuildContext context) {
    final kitchen = Get.find<KitchenStateService>();

    return SafeArea(
      child: Column(
        children: <Widget>[
          Expanded(
            child: CustomScrollView(
              slivers: <Widget>[
                SliverToBoxAdapter(
                  child: Padding(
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
                                    'شو عندك بالثلاجة؟',
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    'حدّد المكونات المتوفرة لنرتب لك الوصفات فوراً',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppTheme.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Obx(() {
                              if (kitchen.pantryIngredientIds.isEmpty) {
                                return const SizedBox.shrink();
                              }
                              return TextButton.icon(
                                onPressed: kitchen.clearPantry,
                                icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                                label: const Text('مسح الكل'),
                                style: TextButton.styleFrom(
                                  foregroundColor: AppTheme.missingAmber,
                                ),
                              );
                            }),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Quick preset buttons
                        SizedBox(
                          height: 40,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: SeedData.pantryPresets.length,
                            separatorBuilder: (_, _) => const SizedBox(width: 8),
                            itemBuilder: (_, index) {
                              final preset = SeedData.pantryPresets[index];
                              return ActionChip(
                                avatar: Icon(
                                  preset.icon,
                                  size: 16,
                                  color: AppTheme.primaryDark,
                                ),
                                label: Text(
                                  preset.titleAr,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.primaryDark,
                                  ),
                                ),
                                backgroundColor: AppTheme.primarySoft,
                                side: BorderSide(
                                  color: AppTheme.primary.withValues(alpha: 0.25),
                                ),
                                onPressed: () {
                                  kitchen.applyPantryPreset(preset);
                                  Get.snackbar(
                                    'تم تجهيز المطبخ',
                                    'تم اختيار مكونات ${preset.titleAr}',
                                    duration: const Duration(seconds: 2),
                                    margin: const EdgeInsets.all(12),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                        Obx(() {
                          final hasText = controller.ingredientQuery.value.isNotEmpty;
                          return TextField(
                            controller: controller.searchTextController,
                            onChanged: controller.updateSearch,
                            decoration: InputDecoration(
                              hintText: 'ابحث عن مكون (مثل: دجاج، بندورة، عدس...)',
                              prefixIcon: const Icon(Icons.search_rounded, color: AppTheme.textMuted),
                              suffixIcon: hasText
                                  ? IconButton(
                                      icon: const Icon(Icons.close_rounded, size: 18),
                                      onPressed: controller.clearSearch,
                                    )
                                  : null,
                            ),
                          );
                        }),
                        const SizedBox(height: 8),
                        const Text(
                          'ملاحظة: الأساسيات كالماء والملح والفلفل الأسود والزيت النباتي تُحتسب متوفرة تلقائياً.',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Categorized ingredient chips
                SliverToBoxAdapter(
                  child: Obx(() {
                    final grouped = controller.groupedIngredients;
                    if (grouped.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 48),
                        child: Center(
                          child: Text(
                            'لا يوجد مكون يطابق بحثك',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ),
                      );
                    }

                    final categories = grouped.keys.toList();
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                      child: Column(
                        children: List<Widget>.generate(categories.length, (index) {
                          final category = categories[index];
                          final items = grouped[category]!;
                          return Container(
                            width: double.infinity,
                            margin: EdgeInsets.only(
                              bottom: index == categories.length - 1 ? 0 : 14,
                            ),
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
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: items.map((ing) {
                                    return Obx(() {
                                      final selected =
                                          kitchen.pantryIngredientIds.contains(ing.id);
                                      return FilterChip(
                                        label: Text(ing.nameAr),
                                        selected: selected,
                                        showCheckmark: true,
                                        checkmarkColor: AppTheme.availableGreen,
                                        selectedColor: AppTheme.availableBg,
                                        backgroundColor: AppTheme.background,
                                        side: BorderSide(
                                          color: selected
                                              ? AppTheme.availableGreen.withValues(alpha: 0.4)
                                              : AppTheme.border,
                                        ),
                                        labelStyle: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: selected
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                          color: selected
                                              ? AppTheme.availableGreen
                                              : AppTheme.textPrimary,
                                        ),
                                        onSelected: (_) =>
                                            kitchen.togglePantryIngredient(ing.id),
                                      );
                                    });
                                  }).toList(),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          // Sticky bottom CTA
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: const BoxDecoration(
              color: AppTheme.surface,
              border: Border(top: BorderSide(color: AppTheme.border)),
            ),
            child: Obx(() {
              final count = controller.matchingRecipeCount;
              final ready = controller.readyNowCount;
              final label = ready > 0
                  ? 'عرض $count وصفة مناسبة ($ready جاهزة الآن)'
                  : 'عرض $count وصفة مناسبة';
              return ElevatedButton.icon(
                onPressed: controller.goToRecipes,
                icon: const Icon(Icons.restaurant_menu_rounded, size: 18),
                label: Text(label),
              );
            }),
          ),
        ],
      ),
    );
  }
}
