import 'dart:math';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/kitchen_models.dart';
import '../../data/seed_data.dart';
import '../../routes/app_routes.dart';
import '../../services/kitchen_state_service.dart';
import '../../services/recipe_search_service.dart';

/// Controls Favorites, Recent recipes, and the Random Dish Picker.
class FavoritesController extends GetxController {
  final KitchenStateService _kitchen = Get.find<KitchenStateService>();
  final RecipeSearchService _search = Get.find<RecipeSearchService>();

  final RxBool randomFromAvailableOnly = true.obs;

  List<RecipeMatch> get favoriteMatches {
    final pantry = _kitchen.pantryIngredientIds.toSet();
    final map = {for (final r in SeedData.recipes) r.id: r};
    return _kitchen.favoriteRecipeIds
        .map((id) => map[id])
        .whereType<Recipe>()
        .map((r) => _search.evaluateMatch(r, pantry))
        .toList();
  }

  List<RecipeMatch> get recentMatches {
    final pantry = _kitchen.pantryIngredientIds.toSet();
    final map = {for (final r in SeedData.recipes) r.id: r};
    return _kitchen.recentRecipeIds
        .map((id) => map[id])
        .whereType<Recipe>()
        .map((r) => _search.evaluateMatch(r, pantry))
        .toList();
  }

  void pickRandomDish() {
    final pantry = _kitchen.pantryIngredientIds.toSet();
    final allRanked = _search.rankRecipes(pantryIds: pantry);

    List<RecipeMatch> pool = allRanked;
    if (randomFromAvailableOnly.value && pantry.isNotEmpty) {
      final ready = allRanked.where((m) => m.isReadyNow).toList();
      if (ready.isNotEmpty) {
        pool = ready;
      } else {
        Get.snackbar(
          'لا توجد وصفة جاهزة ١٠٠٪ حالياً',
          'اخترنا لك من أقرب الوصفات المتاحة لمكوناتك.',
          margin: const EdgeInsets.all(12),
        );
      }
    }

    if (pool.isEmpty) return;
    final chosen = pool[Random().nextInt(pool.length)];
    Get.toNamed(AppRoutes.recipeDetail, arguments: chosen.recipe.id);
  }
}
