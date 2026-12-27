import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/kitchen_models.dart';
import '../data/seed_data.dart';

/// Persists pantry selections, shopping list, favorites, and recent recipes locally.
class KitchenStateService extends GetxService {
  static const String _pantryKey = 'shu_atbakh_pantry_v1';
  static const String _shoppingKey = 'shu_atbakh_shopping_v1';
  static const String _favoritesKey = 'shu_atbakh_favorites_v1';
  static const String _recentsKey = 'shu_atbakh_recents_v1';

  SharedPreferences? _prefs;

  final RxSet<String> pantryIngredientIds = <String>{}.obs;
  final RxList<ShoppingItem> shoppingItems = <ShoppingItem>[].obs;
  final RxList<String> favoriteRecipeIds = <String>[].obs;
  final RxList<String> recentRecipeIds = <String>[].obs;

  Future<KitchenStateService> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      _loadFromPrefs();
    } catch (_) {
      // Safely continue with empty in-memory state if storage fails.
    }
    return this;
  }

  void _loadFromPrefs() {
    final prefs = _prefs;
    if (prefs == null) return;

    try {
      final pantryList = prefs.getStringList(_pantryKey);
      if (pantryList != null) {
        final validIds = pantryList.where(SeedData.ingredientById.containsKey);
        pantryIngredientIds.assignAll(validIds);
      }
    } catch (_) {}

    try {
      final shoppingRaw = prefs.getString(_shoppingKey);
      if (shoppingRaw != null && shoppingRaw.isNotEmpty) {
        final decoded = jsonDecode(shoppingRaw);
        if (decoded is List) {
          final parsed = decoded
              .whereType<Map>()
              .map((item) => ShoppingItem.fromJson(Map<String, dynamic>.from(item)))
              .where((item) => item.nameAr.trim().isNotEmpty)
              .toList();
          shoppingItems.assignAll(parsed);
        }
      }
    } catch (_) {
      shoppingItems.clear();
    }

    try {
      final favList = prefs.getStringList(_favoritesKey);
      if (favList != null) {
        favoriteRecipeIds.assignAll(favList);
      }
    } catch (_) {}

    try {
      final recentsList = prefs.getStringList(_recentsKey);
      if (recentsList != null) {
        recentRecipeIds.assignAll(recentsList);
      }
    } catch (_) {}
  }

  Future<void> _savePantry() async {
    try {
      await _prefs?.setStringList(_pantryKey, pantryIngredientIds.toList());
    } catch (_) {}
  }

  Future<void> _saveShopping() async {
    try {
      final encoded = jsonEncode(shoppingItems.map((e) => e.toJson()).toList());
      await _prefs?.setString(_shoppingKey, encoded);
    } catch (_) {}
  }

  Future<void> _saveFavorites() async {
    try {
      await _prefs?.setStringList(_favoritesKey, favoriteRecipeIds.toList());
    } catch (_) {}
  }

  Future<void> _saveRecents() async {
    try {
      await _prefs?.setStringList(_recentsKey, recentRecipeIds.toList());
    } catch (_) {}
  }

  bool hasIngredient(String ingredientId) {
    final ing = SeedData.ingredientById[ingredientId];
    if (ing != null && ing.isBasic) return true;
    return pantryIngredientIds.contains(ingredientId);
  }

  void togglePantryIngredient(String ingredientId) {
    if (pantryIngredientIds.contains(ingredientId)) {
      pantryIngredientIds.remove(ingredientId);
    } else {
      pantryIngredientIds.add(ingredientId);
    }
    _savePantry();
  }

  void applyPantryPreset(PantryPreset preset) {
    pantryIngredientIds.assignAll(preset.ingredientIds);
    _savePantry();
  }

  void clearPantry() {
    pantryIngredientIds.clear();
    _savePantry();
  }

  bool isFavorite(String recipeId) => favoriteRecipeIds.contains(recipeId);

  void toggleFavorite(String recipeId) {
    if (favoriteRecipeIds.contains(recipeId)) {
      favoriteRecipeIds.remove(recipeId);
    } else {
      favoriteRecipeIds.insert(0, recipeId);
    }
    _saveFavorites();
  }

  void recordRecentRecipe(String recipeId) {
    recentRecipeIds.remove(recipeId);
    recentRecipeIds.insert(0, recipeId);
    if (recentRecipeIds.length > 10) {
      recentRecipeIds.removeRange(10, recentRecipeIds.length);
    }
    _saveRecents();
  }

  /// Adds missing ingredients from a recipe into the shopping list without duplicates.
  int addMissingIngredientsToShopping({
    required List<RecipeIngredient> missingIngredients,
    required double servingRatio,
  }) {
    var addedCount = 0;
    for (final req in missingIngredients) {
      final ing = SeedData.ingredientById[req.ingredientId];
      if (ing == null) continue;
      final alreadyIndex = shoppingItems.indexWhere(
        (item) => item.ingredientId == req.ingredientId && !item.isBought,
      );
      if (alreadyIndex != -1) continue;

      shoppingItems.add(
        ShoppingItem(
          id: '${req.ingredientId}_${DateTime.now().microsecondsSinceEpoch}_$addedCount',
          nameAr: ing.nameAr,
          category: ing.category,
          ingredientId: ing.id,
          quantityLabelAr: req.formattedQuantity(servingRatio),
        ),
      );
      addedCount++;
    }
    if (addedCount > 0) {
      _saveShopping();
    }
    return addedCount;
  }

  void addCustomShoppingItem(String rawName, {PantryCategory category = PantryCategory.vegetables}) {
    final trimmed = rawName.trim();
    if (trimmed.isEmpty) return;
    shoppingItems.insert(
      0,
      ShoppingItem(
        id: 'custom_${DateTime.now().microsecondsSinceEpoch}',
        nameAr: trimmed,
        category: category,
      ),
    );
    _saveShopping();
  }

  void toggleShoppingBought(String itemId) {
    final index = shoppingItems.indexWhere((e) => e.id == itemId);
    if (index == -1) return;
    final current = shoppingItems[index];
    shoppingItems[index] = current.copyWith(isBought: !current.isBought);
    _saveShopping();
  }

  void removeShoppingItem(String itemId) {
    shoppingItems.removeWhere((e) => e.id == itemId);
    _saveShopping();
  }

  void clearBoughtShoppingItems() {
    shoppingItems.removeWhere((e) => e.isBought);
    _saveShopping();
  }

  /// Moves checked/bought items into the user's pantry and removes them from the list.
  int moveBoughtItemsToPantry() {
    final bought = shoppingItems.where((e) => e.isBought).toList();
    if (bought.isEmpty) return 0;

    var movedCount = 0;
    for (final item in bought) {
      if (item.ingredientId != null &&
          SeedData.ingredientById.containsKey(item.ingredientId)) {
        pantryIngredientIds.add(item.ingredientId!);
        movedCount++;
      } else {
        // Attempt name matching against catalog ingredients
        final matched = _findIngredientByName(item.nameAr);
        if (matched != null) {
          pantryIngredientIds.add(matched.id);
          movedCount++;
        }
      }
    }
    shoppingItems.removeWhere((e) => e.isBought);
    _savePantry();
    _saveShopping();
    return movedCount;
  }

  Ingredient? _findIngredientByName(String name) {
    final target = name.trim();
    for (final ing in SeedData.ingredients) {
      if (ing.nameAr == target || ing.aliases.contains(target)) {
        return ing;
      }
    }
    return null;
  }
}
