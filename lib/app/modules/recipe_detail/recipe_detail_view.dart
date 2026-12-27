// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/seed_data.dart';
import '../../routes/app_routes.dart';
import '../../services/cooking_timer_service.dart';
import '../../services/kitchen_state_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/active_timer_bar.dart';
import '../../widgets/dish_header_art.dart';
import '../../widgets/serving_stepper.dart';
import '../../widgets/substitute_sheet.dart';
import 'recipe_detail_controller.dart';

/// Detailed recipe screen with serving scaler, substitute sheets, and step timers.
class RecipeDetailView extends GetView<RecipeDetailController> {
  const RecipeDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final kitchen = Get.find<KitchenStateService>();
    final timerService = Get.find<CookingTimerService>();
    final recipe = controller.recipe;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 108,
        leading: Padding(
          padding: const EdgeInsets.only(right: 8, top: 6, bottom: 6),
          child: TextButton.icon(
            onPressed: () {
              if (Get.key.currentState?.canPop() ?? false) {
                Get.back();
              } else {
                Get.offAllNamed(AppRoutes.shell);
              }
            },
            style: TextButton.styleFrom(
              backgroundColor: AppTheme.primarySoft,
              foregroundColor: AppTheme.primaryDark,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: AppTheme.primary.withValues(alpha: 0.25)),
              ),
            ),
            icon: const Icon(Icons.arrow_forward_rounded, size: 18),
            label: const Text(
              'رجوع',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
          ),
        ),
        title: Text(recipe.titleAr),
        actions: <Widget>[
          Obx(() {
            final isFav = kitchen.isFavorite(recipe.id);
            return IconButton(
              onPressed: () => kitchen.toggleFavorite(recipe.id),
              icon: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? AppTheme.primary : AppTheme.textPrimary,
              ),
              tooltip: 'إضافة للمفضلة',
            );
          }),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            children: <Widget>[
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      DishHeaderArt(
                        category: recipe.dishCategory,
                        height: 152,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        recipe.titleAr,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        recipe.subtitleAr,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.textSecondary,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: <Widget>[
                          _InfoPill(
                            icon: Icons.timer_outlined,
                            label: 'التحضير ${recipe.prepMinutes} د',
                          ),
                          _InfoPill(
                            icon: Icons.local_fire_department_outlined,
                            label: 'الطبخ ${recipe.cookMinutes} د',
                          ),
                          _InfoPill(
                            icon: Icons.signal_cellular_alt_rounded,
                            label: recipe.difficulty.labelAr,
                          ),
                          _InfoPill(
                            icon: Icons.payments_outlined,
                            label: recipe.cost.labelAr,
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      // Ingredients Section
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: AppTheme.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                const Expanded(
                                  child: Text(
                                    'المكونات',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.textPrimary,
                                    ),
                                  ),
                                ),
                                Obx(
                                  () => ServingStepper(
                                    servings: controller.servings.value,
                                    onDecrement: controller.decrementServings,
                                    onIncrement: controller.incrementServings,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ...recipe.ingredients.map((req) {
                              final ing = SeedData.ingredientById[req.ingredientId];
                              if (ing == null) return const SizedBox.shrink();
                              final hasSubs = SeedData.substitutesByIngredient
                                  .containsKey(req.ingredientId);

                              return Obx(() {
                                final isAvailable = kitchen.hasIngredient(req.ingredientId);
                                final isChecked =
                                    controller.checkedIngredients.contains(req.ingredientId);
                                final qtyText =
                                    req.formattedQuantity(controller.servingRatio);

                                return InkWell(
                                  onTap: () =>
                                      controller.toggleIngredientChecked(req.ingredientId),
                                  borderRadius: BorderRadius.circular(10),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 7),
                                    child: Row(
                                      children: <Widget>[
                                        Icon(
                                          isChecked
                                              ? Icons.check_circle_rounded
                                              : Icons.radio_button_unchecked_rounded,
                                          size: 20,
                                          color: isChecked
                                              ? AppTheme.primary
                                              : AppTheme.textMuted,
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: RichText(
                                            text: TextSpan(
                                              style: TextStyle(
                                                fontFamily: AppTheme.fontFamily,
                                                fontFamilyFallback: AppTheme.fontFallback,
                                                fontSize: 14,
                                                color: AppTheme.textPrimary,
                                                decoration: isChecked
                                                    ? TextDecoration.lineThrough
                                                    : TextDecoration.none,
                                              ),
                                              children: <InlineSpan>[
                                                TextSpan(
                                                  text: ing.nameAr,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                if (req.isOptional)
                                                  const TextSpan(
                                                    text: ' (اختياري)',
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      color: AppTheme.textMuted,
                                                    ),
                                                  ),
                                                TextSpan(
                                                  text: ' — $qtyText',
                                                  style: const TextStyle(
                                                    color: AppTheme.textSecondary,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        if (!req.isOptional)
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 3,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isAvailable
                                                  ? AppTheme.availableBg
                                                  : AppTheme.missingBg,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              isAvailable ? 'متوفر' : 'ناقص',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w700,
                                                color: isAvailable
                                                    ? AppTheme.availableGreen
                                                    : AppTheme.missingAmber,
                                              ),
                                            ),
                                          ),
                                        if (hasSubs) ...<Widget>[
                                          const SizedBox(width: 6),
                                          IconButton(
                                            visualDensity: VisualDensity.compact,
                                            padding: EdgeInsets.zero,
                                            constraints: const BoxConstraints(
                                              minWidth: 32,
                                              minHeight: 32,
                                            ),
                                            tooltip: 'عرض البدائل',
                                            icon: const Icon(
                                              Icons.swap_horiz_rounded,
                                              size: 20,
                                              color: AppTheme.primary,
                                            ),
                                            onPressed: () => SubstituteSheet.show(
                                              context,
                                              req.ingredientId,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                );
                              });
                            }),
                            const SizedBox(height: 12),
                            Obx(() {
                              final missingCount = controller.missingIngredients.length;
                              if (missingCount == 0) {
                                return Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppTheme.availableBg,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      Icon(
                                        Icons.check_circle_outline,
                                        size: 18,
                                        color: AppTheme.availableGreen,
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        'كل المكونات الأساسية متوفرة في مطبخك',
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                          color: AppTheme.availableGreen,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }

                              return SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: controller.addMissingToShoppingList,
                                  icon: const Icon(Icons.add_shopping_cart_rounded, size: 18),
                                  label: Text(
                                    'أضف النواقص لقائمة المشتريات ($missingCount)',
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),

                      const SizedBox(height: 18),
                      const Text(
                        'طريقة التحضير',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Steps List
                      ...List<Widget>.generate(recipe.steps.length, (index) {
                        final step = recipe.steps[index];
                        final stepSubs = step.relatedIngredientIds
                            .where(SeedData.substitutesByIngredient.containsKey)
                            .toList();

                        return Obx(() {
                          final isDone = controller.completedSteps.contains(index);
                          final stepLabel = step.timerLabelAr ?? 'الخطوة ${index + 1}';
                          final timerId = '${recipe.id}_$stepLabel';
                          final activeTimer = timerService.timers
                              .firstWhereOrNull((t) => t.id == timerId);

                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: isDone
                                  ? AppTheme.availableBg.withValues(alpha: 0.45)
                                  : AppTheme.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isDone
                                    ? AppTheme.availableGreen.withValues(alpha: 0.35)
                                    : AppTheme.border,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                InkWell(
                                  onTap: () => controller.toggleStepCompleted(index),
                                  borderRadius: BorderRadius.circular(10),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Container(
                                        width: 28,
                                        height: 28,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: isDone
                                              ? AppTheme.availableGreen
                                              : AppTheme.primarySoft,
                                          shape: BoxShape.circle,
                                        ),
                                        child: isDone
                                            ? const Icon(
                                                Icons.check_rounded,
                                                size: 16,
                                                color: Colors.white,
                                              )
                                            : Text(
                                                '${index + 1}',
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppTheme.primaryDark,
                                                ),
                                              ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          step.instructionAr,
                                          style: TextStyle(
                                            fontSize: 14,
                                            height: 1.5,
                                            color: isDone
                                                ? AppTheme.textSecondary
                                                : AppTheme.textPrimary,
                                            decoration: isDone
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (step.timerMinutes != null || stepSubs.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 10, right: 40),
                                    child: Wrap(
                                      spacing: 8,
                                      runSpacing: 8,
                                      children: <Widget>[
                                        if (step.timerMinutes != null)
                                          activeTimer != null
                                              ? ActionChip(
                                                  avatar: Icon(
                                                    activeTimer.isPaused
                                                        ? Icons.play_arrow_rounded
                                                        : Icons.pause_rounded,
                                                    size: 16,
                                                    color: Colors.white,
                                                  ),
                                                  label: Text(
                                                    '${activeTimer.formattedRemaining} • ${activeTimer.stepLabelAr}',
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w700,
                                                    ),
                                                  ),
                                                  backgroundColor: AppTheme.primary,
                                                  side: BorderSide.none,
                                                  onPressed: () =>
                                                      timerService.togglePause(activeTimer.id),
                                                )
                                              : ActionChip(
                                                  avatar: const Icon(
                                                    Icons.timer_outlined,
                                                    size: 16,
                                                    color: AppTheme.primaryDark,
                                                  ),
                                                  label: Text(
                                                    'مؤقت ${step.timerMinutes} دقيقة',
                                                    style: const TextStyle(
                                                      color: AppTheme.primaryDark,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w700,
                                                    ),
                                                  ),
                                                  backgroundColor: AppTheme.primarySoft,
                                                  side: BorderSide(
                                                    color: AppTheme.primary.withValues(alpha: 0.25),
                                                  ),
                                                  onPressed: () =>
                                                      controller.startStepTimer(step, index),
                                                ),
                                        ...stepSubs.map((subId) {
                                          final subIng = SeedData.ingredientById[subId];
                                          if (subIng == null) return const SizedBox.shrink();
                                          return ActionChip(
                                            avatar: const Icon(
                                              Icons.swap_horiz_rounded,
                                              size: 15,
                                              color: AppTheme.textSecondary,
                                            ),
                                            label: Text(
                                              'بديل ${subIng.nameAr}',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: AppTheme.textSecondary,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            backgroundColor: AppTheme.background,
                                            side: const BorderSide(color: AppTheme.border),
                                            onPressed: () =>
                                                SubstituteSheet.show(context, subId),
                                          );
                                        }),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          );
                        });
                      }),
                    ],
                  ),
                ),
              ),
              const ActiveTimerBar(),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 15, color: AppTheme.primary),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
