import 'package:get/get.dart';
import 'recipe_detail_controller.dart';

/// Dependency binding for RecipeDetailView.
class RecipeDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RecipeDetailController>(() => RecipeDetailController());
  }
}
