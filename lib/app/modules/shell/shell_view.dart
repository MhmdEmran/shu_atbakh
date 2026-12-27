// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/kitchen_state_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/active_timer_bar.dart';
import '../favorites/favorites_view.dart';
import '../home/home_view.dart';
import '../pantry/pantry_view.dart';
import '../shopping/shopping_view.dart';
import 'shell_controller.dart';

/// Persistent 4-tab bottom navigation shell with floating active-timer strip.
class ShellView extends GetView<ShellController> {
  const ShellView({super.key});

  @override
  Widget build(BuildContext context) {
    final kitchen = Get.find<KitchenStateService>();

    final pages = const <Widget>[
      HomeView(),
      PantryView(),
      ShoppingView(),
      FavoritesView(),
    ];

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Obx(
            () => IndexedStack(
              index: controller.currentIndex.value,
              children: pages,
            ),
          ),
        ),
      ),
      bottomNavigationBar: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const ActiveTimerBar(),
              Container(
                decoration: const BoxDecoration(
                  color: AppTheme.surface,
                  border: Border(top: BorderSide(color: AppTheme.border)),
                ),
                child: SafeArea(
                  top: false,
                  child: Obx(() {
                    final activeTab = controller.currentIndex.value;
                    final unboughtCount =
                        kitchen.shoppingItems.where((e) => !e.isBought).length;
                    final pantryCount = kitchen.pantryIngredientIds.length;

                    return BottomNavigationBar(
                      currentIndex: activeTab,
                      onTap: controller.switchTab,
                      type: BottomNavigationBarType.fixed,
                      backgroundColor: AppTheme.surface,
                      elevation: 0,
                      selectedItemColor: AppTheme.primary,
                      unselectedItemColor: AppTheme.textSecondary,
                      selectedFontSize: 12,
                      unselectedFontSize: 12,
                      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
                      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
                      items: <BottomNavigationBarItem>[
                        const BottomNavigationBarItem(
                          icon: Icon(Icons.restaurant_menu_outlined),
                          activeIcon: Icon(Icons.restaurant_menu),
                          label: 'الوصفات',
                        ),
                        BottomNavigationBarItem(
                          icon: _CountBadge(
                            count: pantryCount,
                            child: const Icon(Icons.kitchen_outlined),
                          ),
                          activeIcon: _CountBadge(
                            count: pantryCount,
                            child: const Icon(Icons.kitchen),
                          ),
                          label: 'مطبخي',
                        ),
                        BottomNavigationBarItem(
                          icon: _CountBadge(
                            count: unboughtCount,
                            child: const Icon(Icons.shopping_basket_outlined),
                          ),
                          activeIcon: _CountBadge(
                            count: unboughtCount,
                            child: const Icon(Icons.shopping_basket),
                          ),
                          label: 'المشتريات',
                        ),
                        const BottomNavigationBarItem(
                          icon: Icon(Icons.favorite_border),
                          activeIcon: Icon(Icons.favorite),
                          label: 'المفضلة',
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({
    required this.count,
    required this.child,
  });

  final int count;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return child;
    return Badge(
      backgroundColor: AppTheme.primary,
      textColor: Colors.white,
      label: Text(
        count > 99 ? '+٩٩' : '$count',
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
      ),
      child: child,
    );
  }
}
