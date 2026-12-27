// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/kitchen_models.dart';
import '../../data/seed_data.dart';
import '../../services/kitchen_state_service.dart';
import '../../services/recipe_search_service.dart';
import '../shell/shell_controller.dart';

/// Controls the Pantry ("شو عندك بالثلاجة") screen.
class PantryController extends GetxController {
  final KitchenStateService _kitchen = Get.find<KitchenStateService>();
  final RecipeSearchService _search = Get.find<RecipeSearchService>();

  final TextEditingController searchTextController = TextEditingController();
  final RxString ingredientQuery = ''.obs;

  void updateSearch(String value) {
    ingredientQuery.value = value;
  }

  void clearSearch() {
    searchTextController.clear();
    ingredientQuery.value = '';
  }

  /// Non-basic ingredients grouped by category and filtered by current search.
  Map<PantryCategory, List<Ingredient>> get groupedIngredients {
    final normQuery = RecipeSearchService.normalizeArabic(ingredientQuery.value);
    final grouped = <PantryCategory, List<Ingredient>>{};

    for (final cat in PantryCategory.values) {
      grouped[cat] = <Ingredient>[];
    }

    for (final ing in SeedData.ingredients) {
      if (ing.isBasic) continue;
      if (normQuery.isNotEmpty) {
        final nameNorm = RecipeSearchService.normalizeArabic(ing.nameAr);
        final aliasMatch = ing.aliases.any(
          (a) => RecipeSearchService.normalizeArabic(a).contains(normQuery),
        );
        if (!nameNorm.contains(normQuery) && !aliasMatch) {
          continue;
        }
      }
      grouped[ing.category]!.add(ing);
    }

    grouped.removeWhere((_, list) => list.isEmpty);
    return grouped;
  }

  /// Number of recipes ready now or missing <= 2 ingredients with current pantry.
  int get matchingRecipeCount {
    final pantry = _kitchen.pantryIngredientIds.toSet();
    if (pantry.isEmpty) return SeedData.recipes.length;
    final ranked = _search.rankRecipes(pantryIds: pantry);
    final readyOrAlmost = ranked.where((m) => m.isReadyNow || m.isAlmostReady).length;
    return readyOrAlmost > 0 ? readyOrAlmost : ranked.length;
  }

  int get readyNowCount {
    final pantry = _kitchen.pantryIngredientIds.toSet();
    if (pantry.isEmpty) return 0;
    return _search
        .rankRecipes(pantryIds: pantry)
        .where((m) => m.isReadyNow)
        .length;
  }

  void goToRecipes() {
    Get.find<ShellController>().switchTab(0);
  }

  @override
  void onClose() {
    searchTextController.dispose();
    super.onClose();
  }
}
