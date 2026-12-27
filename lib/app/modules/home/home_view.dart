// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/kitchen_models.dart';
import '../../routes/app_routes.dart';
import '../../services/kitchen_state_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/search_filter_pills.dart';
import 'home_controller.dart';

/// Main Recipes discovery tab with smart Arabic search, meal chips, and pantry-ranked sections.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final kitchen = Get.find<KitchenStateService>();

    return SafeArea(
      child: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            const Text(
                              'شو أطبخ اليوم؟',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            Obx(() {
                              final count = kitchen.pantryIngredientIds.length;
                              return Text(
                                count == 0
                                    ? 'حدد أغراض ثلاجتك لنرتب لك الأنسب'
                                    : 'مرتبة حسب $count مكون متوفر في مطبخك',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppTheme.textSecondary,
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: controller.surpriseMe,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.primarySoft,
                          foregroundColor: AppTheme.primaryDark,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(Icons.auto_awesome_outlined, size: 18),
                        label: const Text(
                          'فاجئني بطبخة',
                          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Obx(() {
                    final hasText = controller.searchQuery.value.isNotEmpty;
                    return TextField(
                      controller: controller.searchTextController,
                      onChanged: controller.updateSearch,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        hintText: 'ابحث عن طبخة أو مكون (مثل: دجاج و بطاطا ليس كريمة)',
                        prefixIcon: const Icon(Icons.search_rounded, color: AppTheme.textMuted),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            if (hasText)
                              IconButton(
                                icon: const Icon(Icons.close_rounded, size: 18),
                                onPressed: controller.clearSearch,
                              ),
                            IconButton(
                              tooltip: 'أمثلة البحث',
                              icon: const Icon(
                                Icons.help_outline_rounded,
                                size: 20,
                                color: AppTheme.primary,
                              ),
                              onPressed: () => _showSearchHintSheet(context),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  Obx(() => SearchFilterPills(pills: controller.parsedQuery.displayTokens)),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 52,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: HomeMealFilter.values.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (_, index) {
                        final filter = HomeMealFilter.values[index];
                        return Obx(() {
                          final selected = controller.selectedFilter.value == filter;
                          return  ChoiceChip(
                            
                            label: Text(
                              filter.labelAr,
                              maxLines: 1,
                              softWrap: false,
                            ),
                            selected: selected,
                            showCheckmark: false,
                            selectedColor: AppTheme.primary,
                            side: BorderSide(
                              color: selected ? AppTheme.primary : AppTheme.border,
                            ),
                            onSelected: (_) => controller.selectFilter(filter),
                          );
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Pantry prompt banner when fridge is empty
          SliverToBoxAdapter(
            child: Obx(() {
              if (kitchen.pantryIngredientIds.isNotEmpty) {
                return const SizedBox.shrink();
              }
              return Container(
                margin: const EdgeInsets.fromLTRB(16, 6, 16, 8),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.primarySoft.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.primary.withValues(alpha: 0.2)),
                ),
                child: Row(
                  children: <Widget>[
                    const Icon(Icons.kitchen_outlined, color: AppTheme.primaryDark),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'اختر المكونات الموجودة في ثلاجتك الآن لنعرض لك الوصفات الجاهزة فوراً.',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: controller.openPantryTab,
                      child: const Text(
                        'افتح مطبخي',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),

          // Ranked sections
          SliverToBoxAdapter(
            child: Obx(() {
              final matches = controller.rankedMatches;
              final hasPantry = kitchen.pantryIngredientIds.isNotEmpty;

              if (matches.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const Icon(
                        Icons.search_off_rounded,
                        size: 48,
                        color: AppTheme.textMuted,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'لم نعثر على وصفات تطابق بحثك',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'جرّب إزالة بعض الكلمات أو تغيير التصنيف',
                        style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton(
                        onPressed: () {
                          controller.clearSearch();
                          controller.selectFilter(HomeMealFilter.all);
                        },
                        child: const Text('عرض كل الوصفات'),
                      ),
                    ],
                  ),
                );
              }

              final readyNow = hasPantry
                  ? matches.where((m) => m.isReadyNow).toList()
                  : <RecipeMatch>[];
              final almostReady = hasPantry
                  ? matches.where((m) => m.isAlmostReady).toList()
                  : <RecipeMatch>[];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  if (readyNow.isNotEmpty) ...<Widget>[
                    _SectionHeader(
                      title: 'جاهزة الآن ١٠٠٪',
                      count: readyNow.length,
                      accentColor: AppTheme.availableGreen,
                    ),
                    _HorizontalRecipeStrip(
                      matches: readyNow,
                      kitchen: kitchen,
                    ),
                  ],
                  if (almostReady.isNotEmpty) ...<Widget>[
                    _SectionHeader(
                      title: 'ينقصها مكون واحد أو اثنين',
                      count: almostReady.length,
                      accentColor: AppTheme.missingAmber,
                    ),
                    _HorizontalRecipeStrip(
                      matches: almostReady,
                      kitchen: kitchen,
                    ),
                  ],
                  _SectionHeader(
                    title: 'كل الوصفات المرتبة لك',
                    count: matches.length,
                    accentColor: AppTheme.primary,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    child: LayoutBuilder(
                      builder: (_, constraints) {
                        final isWide = constraints.maxWidth > 500;
                        if (!isWide) {
                          return Column(
                            children: matches.map((m) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Obx(
                                  () => RecipeCard(
                                    match: m,
                                    isFavorite: kitchen.isFavorite(m.recipe.id),
                                    onTap: () => Get.toNamed(
                                      AppRoutes.recipeDetail,
                                      arguments: m.recipe.id,
                                    ),
                                    onToggleFavorite: () =>
                                        kitchen.toggleFavorite(m.recipe.id),
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        }
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: matches.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            mainAxisExtent: 238,
                          ),
                          itemBuilder: (_, index) {
                            final m = matches[index];
                            return Obx(
                              () => RecipeCard(
                                match: m,
                                isFavorite: kitchen.isFavorite(m.recipe.id),
                                onTap: () => Get.toNamed(
                                  AppRoutes.recipeDetail,
                                  arguments: m.recipe.id,
                                ),
                                onToggleFavorite: () =>
                                    kitchen.toggleFavorite(m.recipe.id),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  void _showSearchHintSheet(BuildContext context) {
    const examples = <String>[
      'دجاج و بطاطا',
      'فطور ليس باذنجان',
      'عدس أو فاصوليا',
      'بندور#',
    ];

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppTheme.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'أمثلة بحث ذكية',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'اضغط على أي مثال لتجربته فوراً:',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: examples.map((example) {
                    return ActionChip(
                      avatar: const Icon(
                        Icons.search_rounded,
                        size: 16,
                        color: AppTheme.primaryDark,
                      ),
                      label: Text(
                        example,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryDark,
                        ),
                      ),
                      backgroundColor: AppTheme.primarySoft,
                      side: BorderSide(
                        color: AppTheme.primary.withValues(alpha: 0.25),
                      ),
                      onPressed: () {
                        controller.searchTextController.text = example;
                        controller.updateSearch(example);
                        Navigator.of(ctx).pop();
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.count,
    required this.accentColor,
  });

  final String title;
  final int count;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Row(
        children: <Widget>[
          Flexible(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: accentColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HorizontalRecipeStrip extends StatelessWidget {
  const _HorizontalRecipeStrip({
    required this.matches,
    required this.kitchen,
  });

  final List<RecipeMatch> matches;
  final KitchenStateService kitchen;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 214,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: matches.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (_, index) {
          final m = matches[index];
          return SizedBox(
            width: 224,
            child: Obx(
              () => RecipeCard(
                match: m,
                compact: true,
                isFavorite: kitchen.isFavorite(m.recipe.id),
                onTap: () => Get.toNamed(
                  AppRoutes.recipeDetail,
                  arguments: m.recipe.id,
                ),
                onToggleFavorite: () => kitchen.toggleFavorite(m.recipe.id),
              ),
            ),
          );
        },
      ),
    );
  }
}
