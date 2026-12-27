// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../services/kitchen_state_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/recipe_card.dart';
import 'favorites_controller.dart';

/// Favorites tab with random dish picker, saved recipes, and recently viewed dishes.
class FavoritesView extends GetView<FavoritesController> {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final kitchen = Get.find<KitchenStateService>();

    return SafeArea(
      child: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    'مفضّلتي',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const Text(
                    'وصفاتك المحفوظة وآخر ما تصفحته في المطبخ',
                    style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 14),

                  // Random picker card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                        colors: <Color>[
                          AppTheme.primarySoft,
                          Color(0xFFFFF7ED),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: AppTheme.primary.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Row(
                          children: <Widget>[
                            Icon(Icons.auto_awesome_outlined, color: AppTheme.primaryDark),
                            SizedBox(width: 8),
                            Text(
                              'محتار شو تطبخ؟',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'دع التطبيق يختار لك وجبة مناسبة بضغطة واحدة.',
                          style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                        ),
                        const SizedBox(height: 12),
                        Obx(() {
                          final availableOnly = controller.randomFromAvailableOnly.value;
                          return Wrap(
                            spacing: 8,
                            runSpacing: 8,
                           children: <Widget>[
                              ChoiceChip(
                                label: const Padding(
                                  padding: EdgeInsetsDirectional.only(start: 6, end: 2),
                                  child: Text('من المتوفر عندي'),
                                ),
                                selected: availableOnly,
                                showCheckmark: false,
                                selectedColor: AppTheme.primary,
                                onSelected: (_) =>
                                    controller.randomFromAvailableOnly.value = true,
                              ),
                              ChoiceChip(
                                label: const Padding(
                                  padding: EdgeInsetsDirectional.only(start: 6, end: 2),
                                  child: Text('من كل الوصفات'),
                                ),
                                selected: !availableOnly,
                                showCheckmark: false,
                                selectedColor: AppTheme.primary,
                                onSelected: (_) =>
                                    controller.randomFromAvailableOnly.value = false,
                              ),
                            ],
                          );
                        }),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: controller.pickRandomDish,
                            icon: const Icon(Icons.shuffle_rounded, size: 18),
                            label: const Text('اختر لي عشوائياً'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Saved Favorites
          SliverToBoxAdapter(
            child: Obx(() {
              final favs = controller.favoriteMatches;
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'الوصفات المحفوظة (${favs.length})',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (favs.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.border),
                        ),
                        child: const Column(
                          children: <Widget>[
                            Icon(Icons.favorite_border, size: 34, color: AppTheme.textMuted),
                            SizedBox(height: 8),
                            Text(
                              'لم تحفظ أي وصفة بعد',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'اضغط على رمز القلب في أي وصفة لحفظها هنا',
                              style: TextStyle(fontSize: 12.5, color: AppTheme.textSecondary),
                            ),
                          ],
                        ),
                      )
                    else
                      ...favs.map(
                        (m) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: RecipeCard(
                            match: m,
                            isFavorite: true,
                            onTap: () => Get.toNamed(
                              AppRoutes.recipeDetail,
                              arguments: m.recipe.id,
                            ),
                            onToggleFavorite: () => kitchen.toggleFavorite(m.recipe.id),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),

          // Recently Opened
          SliverToBoxAdapter(
            child: Obx(() {
              final recents = controller.recentMatches;
              if (recents.isEmpty) return const SizedBox(height: 24);
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'تصفحتها مؤخراً',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...recents.map(
                      (m) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: RecipeCard(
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
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
