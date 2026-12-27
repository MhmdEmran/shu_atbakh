// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../data/models/kitchen_models.dart';
import '../theme/app_theme.dart';
import 'dish_header_art.dart';

/// Appetizing recipe card displaying match status, time, difficulty, and favorite toggle.
class RecipeCard extends StatelessWidget {
  const RecipeCard({
    super.key,
    required this.match,
    required this.isFavorite,
    required this.onTap,
    required this.onToggleFavorite,
    this.compact = false,
  });

  final RecipeMatch match;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final recipe = match.recipe;
    return Material(
      color: AppTheme.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              DishHeaderArt(
                category: recipe.dishCategory,
                height: compact ? 92 : 108,
                badge: _MatchBadge(match: match),
                trailingAction: Material(
                  color: Colors.white.withValues(alpha: 0.9),
                  shape: const CircleBorder(),
                  child: InkWell(
                    onTap: onToggleFavorite,
                    customBorder: const CircleBorder(),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        size: 18,
                        color: isFavorite ? AppTheme.primary : AppTheme.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      recipe.titleAr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      recipe.subtitleAr,
                      maxLines: compact ? 1 : 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: <Widget>[
                        _MetaChip(
                          icon: Icons.schedule_outlined,
                          label: '${recipe.totalMinutes} دقيقة',
                        ),
                        _MetaChip(
                          icon: Icons.restaurant_menu_outlined,
                          label: recipe.dishCategory.labelAr,
                        ),
                        if (!compact)
                          _MetaChip(
                            icon: Icons.payments_outlined,
                            label: recipe.cost.labelAr,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MatchBadge extends StatelessWidget {
  const _MatchBadge({required this.match});

  final RecipeMatch match;

  @override
  Widget build(BuildContext context) {
    final bool isReady = match.isReadyNow;
    final int missingCount = match.missingIngredientIds.length;

    final Color bgColor;
    final Color fgColor;
    final String label;

    if (isReady) {
      bgColor = AppTheme.availableBg;
      fgColor = AppTheme.availableGreen;
      label = 'جاهز ١٠٠٪';
    } else if (missingCount <= 2) {
      bgColor = AppTheme.missingBg;
      fgColor = AppTheme.missingAmber;
      label = missingCount == 1 ? 'ينقصه مكون واحد' : 'ينقصه مكونان';
    } else {
      bgColor = Colors.white.withValues(alpha: 0.92);
      fgColor = AppTheme.textSecondary;
      label = 'تطابق ${match.matchPercentage}٪';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: fgColor.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: fgColor,
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 14, color: AppTheme.textMuted),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }
}
