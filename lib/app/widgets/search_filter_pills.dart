// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../data/models/kitchen_models.dart';
import '../theme/app_theme.dart';

/// Displays parsed natural-word filter pills below the search bar.
class SearchFilterPills extends StatelessWidget {
  const SearchFilterPills({
    super.key,
    required this.pills,
  });

  final List<QueryFilterPill> pills;

  @override
  Widget build(BuildContext context) {
    if (pills.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: pills.map((pill) {
          final bg = pill.isExclude ? AppTheme.missingBg : AppTheme.primarySoft;
          final fg = pill.isExclude ? AppTheme.missingAmber : AppTheme.primaryDark;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: fg.withValues(alpha: 0.25)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  pill.isExclude ? Icons.block_rounded : Icons.search_rounded,
                  size: 13,
                  color: fg,
                ),
                const SizedBox(width: 4),
                Text(
                  pill.labelAr,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: fg,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
