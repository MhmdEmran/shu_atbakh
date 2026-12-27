import 'package:get/get.dart';
import '../data/models/kitchen_models.dart';
import '../data/seed_data.dart';

/// Arabic text normalization, natural Boolean query parsing, and pantry match ranking.
class RecipeSearchService extends GetxService {
  /// Normalizes Arabic text for resilient search while preserving original display strings.
  static String normalizeArabic(String input) {
    var text = input.trim().toLowerCase();
    // Strip diacritics and tatweel
    text = text.replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '');
    // Normalize alef, ta marbuta, alef maqsura
    text = text
        .replaceAll(RegExp(r'[أإآ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي');
    return text;
  }

  /// Tokenizes normalized text into searchable words, adding Al-stripped variants.
  static Set<String> extractSearchTokens(String text) {
    final normalized = normalizeArabic(text);
    final words = normalized.split(RegExp(r'[\s،,.;:!?()]+')).where((w) => w.isNotEmpty);
    final result = <String>{};
    for (final word in words) {
      result.add(word);
      if (word.startsWith('ال') && word.length > 3) {
        result.add(word.substring(2));
      }
    }
    return result;
  }

  /// Parses natural Arabic query supporting:
  /// - Plain words (implicit AND)
  /// - `و` (AND), `أو` (OR), `ليس` (exclude)
  /// - `"عبارة محددة"` (quoted phrase, safely handling unclosed quotes)
  /// - `كلمة#` (prefix truncation)
  ParsedQuery parseQuery(String rawQuery) {
    final trimmed = rawQuery.trim();
    if (trimmed.isEmpty) {
      return const ParsedQuery(
        rawQuery: '',
        includeGroups: <List<String>>[],
        excludeTerms: <String>[],
        displayTokens: <QueryFilterPill>[],
      );
    }

    final rawTokens = _tokenizeQuery(trimmed);
    final includeGroups = <List<String>>[];
    final excludeTerms = <String>[];
    final displayTokens = <QueryFilterPill>[];

    var nextIsOr = false;
    var nextIsExclude = false;

    for (final token in rawTokens) {
      final norm = normalizeArabic(token);
      if (norm.isEmpty) continue;

      if (norm == 'و') {
        nextIsOr = false;
        continue;
      }
      if (norm == 'او') {
        nextIsOr = true;
        continue;
      }
      if (norm == 'ليس' || norm == 'بدون') {
        nextIsExclude = true;
        nextIsOr = false;
        continue;
      }

      final displayClean = token.replaceAll('#', '');
      if (nextIsExclude) {
        excludeTerms.add(norm);
        displayTokens.add(
          QueryFilterPill(labelAr: 'بدون: $displayClean', isExclude: true),
        );
        nextIsExclude = false;
      } else if (nextIsOr && includeGroups.isNotEmpty) {
        includeGroups.last.add(norm);
        displayTokens.add(
          QueryFilterPill(labelAr: 'أو: $displayClean', isExclude: false),
        );
        nextIsOr = false;
      } else {
        includeGroups.add(<String>[norm]);
        displayTokens.add(
          QueryFilterPill(labelAr: 'يحتوي: $displayClean', isExclude: false),
        );
        nextIsOr = false;
      }
    }

    return ParsedQuery(
      rawQuery: trimmed,
      includeGroups: includeGroups,
      excludeTerms: excludeTerms,
      displayTokens: displayTokens,
    );
  }

  List<String> _tokenizeQuery(String input) {
    final tokens = <String>[];
    // Matches balanced quotes, unclosed trailing quote, or non-whitespace tokens
    final regex = RegExp(r'"([^"]*)"?|\S+');
    for (final match in regex.allMatches(input)) {
      final quoted = match.group(1);
      final plain = match.group(0);
      final value = (quoted ?? plain ?? '').replaceAll('"', '').trim();
      if (value.isNotEmpty) {
        tokens.add(value);
      }
    }
    return tokens;
  }

  /// Evaluates whether a [recipe] satisfies [parsedQuery].
  bool matchesQuery(Recipe recipe, ParsedQuery parsedQuery) {
    if (parsedQuery.isEmpty) return true;

    final searchableText = _buildRecipeSearchText(recipe);
    final searchableNorm = normalizeArabic(searchableText);
    final wordTokens = extractSearchTokens(searchableText);

    for (final term in parsedQuery.excludeTerms) {
      if (_matchesTerm(term, searchableNorm, wordTokens)) {
        return false;
      }
    }

    for (final orGroup in parsedQuery.includeGroups) {
      final groupMatched = orGroup.any(
        (term) => _matchesTerm(term, searchableNorm, wordTokens),
      );
      if (!groupMatched) return false;
    }
    return true;
  }

  bool _matchesTerm(String normTerm, String searchableNorm, Set<String> wordTokens) {
    var term = normTerm;
    final isPrefix = term.endsWith('#') || term.endsWith('*');
    if (isPrefix) {
      term = term.substring(0, term.length - 1);
    }
    if (term.isEmpty) return true;

    final strippedTerm =
        term.startsWith('ال') && term.length > 3 ? term.substring(2) : term;

    if (term.contains(' ')) {
      return searchableNorm.contains(term) || searchableNorm.contains(strippedTerm);
    }

    if (isPrefix) {
      return wordTokens.any((w) => w.startsWith(term) || w.startsWith(strippedTerm));
    }

    return wordTokens.any(
      (w) => w == term || w == strippedTerm || w.contains(term) || w.contains(strippedTerm),
    );
  }

  String _buildRecipeSearchText(Recipe recipe) {
    final buffer = StringBuffer()
      ..write(recipe.titleAr)
      ..write(' ')
      ..write(recipe.subtitleAr)
      ..write(' ')
      ..write(recipe.dishCategory.labelAr)
      ..write(' ')
      ..write(recipe.difficulty.labelAr)
      ..write(' ')
      ..write(recipe.cost.labelAr)
      ..write(' ')
      ..write(recipe.tagsAr.join(' '));

    for (final req in recipe.ingredients) {
      final ing = SeedData.ingredientById[req.ingredientId];
      if (ing != null) {
        buffer
          ..write(' ')
          ..write(ing.nameAr)
          ..write(' ')
          ..write(ing.aliases.join(' '));
      }
    }
    return buffer.toString();
  }

  /// Computes match percentage and missing essential ingredients against [pantryIds].
  RecipeMatch evaluateMatch(Recipe recipe, Set<String> pantryIds) {
    final missing = <String>[];
    var totalEssential = 0;
    var availableEssential = 0;

    for (final req in recipe.ingredients) {
      final ing = SeedData.ingredientById[req.ingredientId];
      if (req.isOptional || (ing != null && ing.isBasic)) {
        continue;
      }
      totalEssential++;
      if (pantryIds.contains(req.ingredientId)) {
        availableEssential++;
      } else {
        missing.add(req.ingredientId);
      }
    }

    final percentage = totalEssential == 0
        ? 100
        : ((availableEssential / totalEssential) * 100).round();

    return RecipeMatch(
      recipe: recipe,
      availableEssentialCount: availableEssential,
      totalEssentialCount: totalEssential,
      missingIngredientIds: missing,
      matchPercentage: percentage,
    );
  }

  /// Ranks all recipes (or filtered subset) by pantry match descending, then shortest time.
  List<RecipeMatch> rankRecipes({
    required Set<String> pantryIds,
    ParsedQuery? query,
    DishCategory? categoryFilter,
    bool quickOnly = false,
  }) {
    final results = <RecipeMatch>[];

    for (final recipe in SeedData.recipes) {
      if (categoryFilter != null && recipe.dishCategory != categoryFilter) {
        continue;
      }
      if (quickOnly && recipe.totalMinutes > 20) {
        continue;
      }
      if (query != null && !matchesQuery(recipe, query)) {
        continue;
      }
      results.add(evaluateMatch(recipe, pantryIds));
    }

    results.sort((a, b) {
      final pctCmp = b.matchPercentage.compareTo(a.matchPercentage);
      if (pctCmp != 0) return pctCmp;
      final missingCmp =
          a.missingIngredientIds.length.compareTo(b.missingIngredientIds.length);
      if (missingCmp != 0) return missingCmp;
      return a.recipe.totalMinutes.compareTo(b.recipe.totalMinutes);
    });

    return results;
  }
}
