// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/kitchen_models.dart';
import '../../data/seed_data.dart';
import '../../services/cooking_timer_service.dart';
import '../../services/kitchen_state_service.dart';

/// Manages serving scaling, step completion checkmarks, and shopping additions for a recipe.
class RecipeDetailController extends GetxController {
  final KitchenStateService _kitchen = Get.find<KitchenStateService>();
  final CookingTimerService _timers = Get.find<CookingTimerService>();

  late final Recipe recipe;
  final RxInt servings = 2.obs;
  final RxSet<int> completedSteps = <int>{}.obs;
  final RxSet<String> checkedIngredients = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    final argId = Get.arguments as String?;
    recipe = SeedData.recipes.firstWhere(
      (r) => r.id == argId,
      orElse: () => SeedData.recipes.first,
    );
    servings.value = recipe.defaultServings;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _kitchen.recordRecentRecipe(recipe.id);
    });
  }

  double get servingRatio => servings.value / recipe.defaultServings;

  void incrementServings() {
    if (servings.value < 12) servings.value++;
  }

  void decrementServings() {
    if (servings.value > 1) servings.value--;
  }

  void toggleStepCompleted(int stepIndex) {
    if (completedSteps.contains(stepIndex)) {
      completedSteps.remove(stepIndex);
    } else {
      completedSteps.add(stepIndex);
    }
  }

  void toggleIngredientChecked(String ingredientId) {
    if (checkedIngredients.contains(ingredientId)) {
      checkedIngredients.remove(ingredientId);
    } else {
      checkedIngredients.add(ingredientId);
    }
  }

  List<RecipeIngredient> get missingIngredients {
    return recipe.ingredients.where((req) {
      if (req.isOptional) return false;
      return !_kitchen.hasIngredient(req.ingredientId);
    }).toList();
  }

  void addMissingToShoppingList() {
    final missing = missingIngredients;
    if (missing.isEmpty) {
      Get.snackbar(
        'كل المكونات متوفرة',
        'جميع المكونات الأساسية لهذه الوصفة موجودة في مطبخك.',
        margin: const EdgeInsets.all(12),
      );
      return;
    }

    final added = _kitchen.addMissingIngredientsToShopping(
      missingIngredients: missing,
      servingRatio: servingRatio,
    );

    if (added == 0) {
      Get.snackbar(
        'موجودة مسبقاً',
        'جميع النواقص مضافة بالفعل إلى قائمة المشتريات.',
        margin: const EdgeInsets.all(12),
      );
    } else {
      Get.snackbar(
        'تمت الإضافة للمشتريات',
        'أُضيف $added مكون ناقص إلى قائمة المشتريات.',
        margin: const EdgeInsets.all(12),
      );
    }
  }

  void startStepTimer(RecipeStep step, int stepIndex) {
    final minutes = step.timerMinutes;
    if (minutes == null || minutes <= 0) return;
    final label = step.timerLabelAr ?? 'الخطوة ${stepIndex + 1}';
    _timers.startTimer(
      recipeId: recipe.id,
      recipeTitleAr: recipe.titleAr,
      stepLabelAr: label,
      minutes: minutes,
    );
  }
}
