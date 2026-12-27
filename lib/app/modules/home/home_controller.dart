import 'dart:math';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/kitchen_models.dart';
import '../../routes/app_routes.dart';
import '../../services/kitchen_state_service.dart';
import '../../services/recipe_search_service.dart';
import '../shell/shell_controller.dart';

/// Filter mode chips on the Home recipes tab.
enum HomeMealFilter {
  all('الكل'),
  breakfast('فطور'),
  lunch('غداء'),
  soups('شوربات'),
  salads('سلطات'),
  quick20('سريع (≤ ٢٠ د)');

  const HomeMealFilter(this.labelAr);
  final String labelAr;
}

/// Manages recipe search, natural query parsing, meal filtering, and fridge ranking.
class HomeController extends GetxController {
  final KitchenStateService _kitchen = Get.find<KitchenStateService>();
  final RecipeSearchService _search = Get.find<RecipeSearchService>();

  final TextEditingController searchTextController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final Rx<HomeMealFilter> selectedFilter = HomeMealFilter.all.obs;

  ParsedQuery get parsedQuery => _search.parseQuery(searchQuery.value);

  List<RecipeMatch> get rankedMatches {
    final filter = selectedFilter.value;
    DishCategory? category;
    var quickOnly = false;

    switch (filter) {
      case HomeMealFilter.all:
        break;
      case HomeMealFilter.breakfast:
        category = DishCategory.breakfast;
      case HomeMealFilter.lunch:
        category = DishCategory.lunch;
      case HomeMealFilter.soups:
        category = DishCategory.soups;
      case HomeMealFilter.salads:
        category = DishCategory.salads;
      case HomeMealFilter.quick20:
        quickOnly = true;
    }

    return _search.rankRecipes(
      pantryIds: _kitchen.pantryIngredientIds.toSet(),
      query: parsedQuery,
      categoryFilter: category,
      quickOnly: quickOnly,
    );
  }

  void updateSearch(String value) {
    searchQuery.value = value;
  }

  void clearSearch() {
    searchTextController.clear();
    searchQuery.value = '';
  }

  void selectFilter(HomeMealFilter filter) {
    selectedFilter.value = filter;
  }

  void openPantryTab() {
    Get.find<ShellController>().switchTab(1);
  }

  void surpriseMe() {
    final matches = rankedMatches;
    if (matches.isEmpty) return;
    final ready = matches.where((m) => m.isReadyNow).toList();
    final pool = ready.isNotEmpty ? ready : matches;
    final chosen = pool[Random().nextInt(pool.length)];
    Get.toNamed(AppRoutes.recipeDetail, arguments: chosen.recipe.id);
  }

  @override
  void onClose() {
    searchTextController.dispose();
    super.onClose();
  }
}
