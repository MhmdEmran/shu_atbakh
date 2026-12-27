// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'app/services/cooking_timer_service.dart';
import 'app/services/kitchen_state_service.dart';
import 'app/services/recipe_search_service.dart';
import 'app/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Get.putAsync<KitchenStateService>(() => KitchenStateService().init());
  Get.put<RecipeSearchService>(RecipeSearchService(), permanent: true);
  Get.put<CookingTimerService>(CookingTimerService(), permanent: true);

  runApp(const ShuAtbakhApp());
}

/// Root widget for Shu Atbakh Arabic kitchen assistant.
class ShuAtbakhApp extends StatelessWidget {
  const ShuAtbakhApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'شو أطبخ',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      fallbackLocale: const Locale('ar'),
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.shell,
      getPages: AppPages.pages,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
