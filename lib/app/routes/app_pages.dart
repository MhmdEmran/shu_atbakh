import 'package:get/get.dart';
import '../modules/recipe_detail/recipe_detail_binding.dart';
import '../modules/recipe_detail/recipe_detail_view.dart';
import '../modules/shell/shell_binding.dart';
import '../modules/shell/shell_view.dart';
import 'app_routes.dart';

/// Application route table using GetX pages and default hash routing.
class AppPages {
  AppPages._();

  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: AppRoutes.shell,
      page: () => const ShellView(),
      binding: ShellBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.recipeDetail,
      page: () => const RecipeDetailView(),
      binding: RecipeDetailBinding(),
    ),
  ];
}
