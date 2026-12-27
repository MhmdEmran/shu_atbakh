import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shu_atbakh/app/data/models/kitchen_models.dart';
import 'package:shu_atbakh/app/data/seed_data.dart';
import 'package:shu_atbakh/app/services/kitchen_state_service.dart';
import 'package:shu_atbakh/app/services/recipe_search_service.dart';

void main() {
  group('SeedData integrity', () {
    test('has 26 recipes, 45+ ingredients, and 28+ substitutes', () {
      expect(SeedData.recipes.length, 26);
      expect(SeedData.ingredients.length, greaterThanOrEqualTo(45));
      expect(SeedData.substitutes.length, greaterThanOrEqualTo(28));
    });

    test('each pantry preset unlocks at least 3 recipes at 100% match', () {
      final search = RecipeSearchService();
      for (final preset in SeedData.pantryPresets) {
        final pantry = preset.ingredientIds.toSet();
        final readyRecipes = SeedData.recipes
            .map((r) => search.evaluateMatch(r, pantry))
            .where((m) => m.isReadyNow)
            .toList();
        expect(
          readyRecipes.length,
          greaterThanOrEqualTo(3),
          reason: 'Preset ${preset.id} only unlocked ${readyRecipes.length} recipes',
        );
      }
    });
  });

  group('RecipeSearchService', () {
    final search = RecipeSearchService();

    test('normalizes Arabic letters, diacritics, and leading ال', () {
      expect(RecipeSearchService.normalizeArabic('أَرُزّ إِفطار آكل'), 'ارز افطار اكل');
      expect(RecipeSearchService.normalizeArabic('شُورْبَة'), 'شوربه');
      expect(RecipeSearchService.normalizeArabic('مقلوبى'), 'مقلوبي');
      final tokens = RecipeSearchService.extractSearchTokens('البطاطا');
      expect(tokens, contains('بطاطا'));
    });

    test('supports operators و, أو, ليس, quotes, and # prefix truncation', () {
      final qAnd = search.parseQuery('دجاج و بطاطا');
      final resAnd = search.rankRecipes(pantryIds: const <String>{}, query: qAnd);
      expect(resAnd.any((m) => m.recipe.id == 'baked_chicken_potato'), isTrue);

      final qOr = search.parseQuery('عدس أو فاصوليا');
      final resOr = search.rankRecipes(pantryIds: const <String>{}, query: qOr);
      expect(resOr.any((m) => m.recipe.id == 'mujadara'), isTrue);
      expect(resOr.any((m) => m.recipe.id == 'white_beans_stew'), isTrue);

      final qExclude = search.parseQuery('فطور ليس باذنجان');
      final resExclude = search.rankRecipes(pantryIds: const <String>{}, query: qExclude);
      expect(resExclude.any((m) => m.recipe.id == 'shakshuka'), isTrue);
      expect(resExclude.any((m) => m.recipe.id == 'maqluba_eggplant'), isFalse);

      final qQuoted = search.parseQuery('"دجاج بالفرن"');
      final resQuoted = search.rankRecipes(pantryIds: const <String>{}, query: qQuoted);
      expect(resQuoted.any((m) => m.recipe.id == 'baked_chicken_potato'), isTrue);

      final qPrefix = search.parseQuery('بندور#');
      final resPrefix = search.rankRecipes(pantryIds: const <String>{}, query: qPrefix);
      expect(resPrefix, isNotEmpty);
    });

    test('handles malformed queries safely without throwing', () {
      for (final bad in <String>['"دجاج بالفرن', 'دجاج و', 'فطور ليس', 'أو', '   ']) {
        final parsed = search.parseQuery(bad);
        final results = search.rankRecipes(pantryIds: const <String>{}, query: parsed);
        expect(results, isA<List<RecipeMatch>>());
      }
    });

    test('all clickable example search chips return non-empty results', () {
      const examples = <String>[
        'دجاج و بطاطا',
        'فطور ليس باذنجان',
        'عدس أو فاصوليا',
        'بندور#',
      ];
      for (final example in examples) {
        final parsed = search.parseQuery(example);
        final results = search.rankRecipes(pantryIds: const <String>{}, query: parsed);
        expect(
          results,
          isNotEmpty,
          reason: 'Example "$example" returned no results',
        );
      }
    });
  });

  group('Scaling & KitchenStateService', () {
    test('formats scaled quantities with clean fractions and integers', () {
      expect(formatArabicAmount(0.5), '½');
      expect(formatArabicAmount(0.25), '¼');
      expect(formatArabicAmount(0.75), '¾');
      expect(formatArabicAmount(1.5), '1½');
      expect(formatArabicAmount(2.0), '2');
      expect(formatArabicAmount(1.333333), '1⅓');
    });

    test('moves bought shopping items into pantry', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final service = await KitchenStateService().init();

      service.addMissingIngredientsToShopping(
        missingIngredients: const <RecipeIngredient>[
          RecipeIngredient(ingredientId: 'tomato', amount: 2, unitAr: 'حبة'),
        ],
        servingRatio: 1.0,
      );
      expect(service.shoppingItems.length, 1);

      service.toggleShoppingBought(service.shoppingItems.first.id);
      final moved = service.moveBoughtItemsToPantry();

      expect(moved, 1);
      expect(service.shoppingItems, isEmpty);
      expect(service.pantryIngredientIds.contains('tomato'), isTrue);
    });
  });
}
