// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Pantry ingredient category used across pantry selection and shopping list.
enum PantryCategory {
  vegetables('خضار', Icons.eco_outlined, Color(0xFF15803D)),
  proteins('دجاج ولحوم', Icons.set_meal_outlined, Color(0xFFB91C1C)),
  dairyEggs('بيض وألبان وأجبان', Icons.egg_outlined, Color(0xFFD97706)),
  grainsLegumes('حبوب وبقوليات', Icons.rice_bowl_outlined, Color(0xFFA16207)),
  cannedSauces('معلبات وصلصات', Icons.kitchen_outlined, Color(0xFFC2410C)),
  breadPastry('خبز ومعجنات', Icons.bakery_dining_outlined, Color(0xFF9A3412)),
  spicesHerbs('بهارات ومطيبات', Icons.spa_outlined, Color(0xFF0F766E));

  const PantryCategory(this.labelAr, this.icon, this.accentColor);
  final String labelAr;
  final IconData icon;
  final Color accentColor;
}

/// Dish category for styling headers and filtering.
enum DishCategory {
  breakfast('فطور', Icons.wb_sunny_outlined, Color(0xFFD97706), Color(0xFFFEF3C7)),
  lunch('غداء', Icons.restaurant_outlined, Color(0xFFC2410C), Color(0xFFFFEDD5)),
  soups('شوربات', Icons.soup_kitchen_outlined, Color(0xFFB45309), Color(0xFFFEF3C7)),
  salads('سلطات', Icons.eco_outlined, Color(0xFF15803D), Color(0xFFDCFCE7)),
  quick('سريع', Icons.bolt_outlined, Color(0xFF9A3412), Color(0xFFFFEDD5));

  const DishCategory(this.labelAr, this.icon, this.accentColor, this.softColor);
  final String labelAr;
  final IconData icon;
  final Color accentColor;
  final Color softColor;
}

/// Difficulty level in Arabic.
enum RecipeDifficulty {
  easy('سهل'),
  medium('متوسط');

  const RecipeDifficulty(this.labelAr);
  final String labelAr;
}

/// Cost tier in Arabic.
enum RecipeCost {
  budget('اقتصادي'),
  moderate('معتدل');

  const RecipeCost(this.labelAr);
  final String labelAr;
}

/// Single kitchen ingredient in the catalog.
class Ingredient {
  const Ingredient({
    required this.id,
    required this.nameAr,
    required this.category,
    this.isBasic = false,
    this.aliases = const <String>[],
  });

  final String id;
  final String nameAr;
  final PantryCategory category;

  /// True for universal staples (salt, water, black pepper, vegetable oil).
  final bool isBasic;
  final List<String> aliases;
}

/// Ingredient requirement inside a recipe, with base amount for [Recipe.defaultServings].
class RecipeIngredient {
  const RecipeIngredient({
    required this.ingredientId,
    required this.amount,
    required this.unitAr,
    this.isOptional = false,
    this.noteAr,
  });

  final String ingredientId;
  final double amount;
  final String unitAr;
  final bool isOptional;
  final String? noteAr;

  /// Scales quantity by serving ratio and formats with clean Arabic fractions.
  String formattedQuantity(double ratio) {
    if (amount <= 0) {
      return unitAr;
    }
    final scaled = amount * ratio;
    final formattedNumber = formatArabicAmount(scaled);
    if (unitAr.isEmpty) {
      return formattedNumber;
    }
    return '$formattedNumber $unitAr';
  }
}

/// Formats numbers with clean Unicode fractions and sensible rounding for kitchen quantities.
String formatArabicAmount(double value) {
  if (value <= 0) return 'قليل';
  final whole = value.floor();
  final frac = value - whole;

  String? fracSymbol;
  if ((frac - 0.25).abs() < 0.04) {
    fracSymbol = '¼';
  } else if ((frac - 0.333).abs() < 0.045) {
    fracSymbol = '⅓';
  } else if ((frac - 0.5).abs() < 0.06) {
    fracSymbol = '½';
  } else if ((frac - 0.667).abs() < 0.045) {
    fracSymbol = '⅔';
  } else if ((frac - 0.75).abs() < 0.04) {
    fracSymbol = '¾';
  }

  if (whole == 0 && fracSymbol != null) {
    return fracSymbol;
  }
  if (whole > 0 && fracSymbol != null) {
    return '$whole$fracSymbol';
  }
  if (frac < 0.09) {
    return '$whole';
  }
  if (frac > 0.91) {
    return '${whole + 1}';
  }
  return value.toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '');
}

/// Single step in a recipe, optionally carrying a cooking timer and inline ingredient link.
class RecipeStep {
  const RecipeStep({
    required this.instructionAr,
    this.timerMinutes,
    this.timerLabelAr,
    this.relatedIngredientIds = const <String>[],
  });

  final String instructionAr;
  final int? timerMinutes;
  final String? timerLabelAr;
  final List<String> relatedIngredientIds;
}

/// Practical kitchen substitution for an ingredient.
class IngredientSubstitute {
  const IngredientSubstitute({
    required this.ingredientId,
    required this.substituteTitleAr,
    required this.detailsAr,
  });

  final String ingredientId;
  final String substituteTitleAr;
  final String detailsAr;
}

/// Full recipe definition.
class Recipe {
  const Recipe({
    required this.id,
    required this.titleAr,
    required this.subtitleAr,
    required this.dishCategory,
    required this.prepMinutes,
    required this.cookMinutes,
    required this.defaultServings,
    required this.difficulty,
    required this.cost,
    required this.tagsAr,
    required this.ingredients,
    required this.steps,
  });

  final String id;
  final String titleAr;
  final String subtitleAr;
  final DishCategory dishCategory;
  final int prepMinutes;
  final int cookMinutes;
  final int defaultServings;
  final RecipeDifficulty difficulty;
  final RecipeCost cost;
  final List<String> tagsAr;
  final List<RecipeIngredient> ingredients;
  final List<RecipeStep> steps;

  int get totalMinutes => prepMinutes + cookMinutes;
}

/// Pantry preset bundle for one-tap fridge population.
class PantryPreset {
  const PantryPreset({
    required this.id,
    required this.titleAr,
    required this.subtitleAr,
    required this.icon,
    required this.ingredientIds,
  });

  final String id;
  final String titleAr;
  final String subtitleAr;
  final IconData icon;
  final List<String> ingredientIds;
}

/// Shopping list item persisted locally.
class ShoppingItem {
  const ShoppingItem({
    required this.id,
    required this.nameAr,
    required this.category,
    this.ingredientId,
    this.quantityLabelAr = '',
    this.isBought = false,
  });

  final String id;
  final String nameAr;
  final PantryCategory category;
  final String? ingredientId;
  final String quantityLabelAr;
  final bool isBought;

  ShoppingItem copyWith({
    String? id,
    String? nameAr,
    PantryCategory? category,
    String? ingredientId,
    String? quantityLabelAr,
    bool? isBought,
  }) {
    return ShoppingItem(
      id: id ?? this.id,
      nameAr: nameAr ?? this.nameAr,
      category: category ?? this.category,
      ingredientId: ingredientId ?? this.ingredientId,
      quantityLabelAr: quantityLabelAr ?? this.quantityLabelAr,
      isBought: isBought ?? this.isBought,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'nameAr': nameAr,
        'category': category.name,
        'ingredientId': ingredientId,
        'quantityLabelAr': quantityLabelAr,
        'isBought': isBought,
      };

  factory ShoppingItem.fromJson(Map<String, dynamic> json) {
    final categoryName = json['category'] as String? ?? '';
    final parsedCategory = PantryCategory.values.firstWhere(
      (c) => c.name == categoryName,
      orElse: () => PantryCategory.vegetables,
    );
    return ShoppingItem(
      id: json['id'] as String? ?? '',
      nameAr: json['nameAr'] as String? ?? '',
      category: parsedCategory,
      ingredientId: json['ingredientId'] as String?,
      quantityLabelAr: json['quantityLabelAr'] as String? ?? '',
      isBought: json['isBought'] as bool? ?? false,
    );
  }
}

/// Parsed natural-language Arabic search query with Boolean/quote/prefix operators.
class ParsedQuery {
  const ParsedQuery({
    required this.rawQuery,
    required this.includeGroups,
    required this.excludeTerms,
    required this.displayTokens,
  });

  final String rawQuery;

  /// Outer list is ANDed together; each inner list is a group of ORed terms.
  final List<List<String>> includeGroups;
  final List<String> excludeTerms;
  final List<QueryFilterPill> displayTokens;

  bool get isEmpty => includeGroups.isEmpty && excludeTerms.isEmpty;
}

/// Visual filter pill derived from natural search input.
class QueryFilterPill {
  const QueryFilterPill({
    required this.labelAr,
    required this.isExclude,
  });

  final String labelAr;
  final bool isExclude;
}

/// Result of matching a recipe against the user's current pantry.
class RecipeMatch {
  const RecipeMatch({
    required this.recipe,
    required this.availableEssentialCount,
    required this.totalEssentialCount,
    required this.missingIngredientIds,
    required this.matchPercentage,
  });

  final Recipe recipe;
  final int availableEssentialCount;
  final int totalEssentialCount;
  final List<String> missingIngredientIds;
  final int matchPercentage;

  bool get isReadyNow => missingIngredientIds.isEmpty;
  bool get isAlmostReady =>
      missingIngredientIds.isNotEmpty && missingIngredientIds.length <= 2;
}
