import 'package:get/get.dart';
import '../favorites/favorites_controller.dart';
import '../home/home_controller.dart';
import '../pantry/pantry_controller.dart';
import '../shopping/shopping_controller.dart';
import 'shell_controller.dart';

/// Registers the shell and all four main tab controllers.
class ShellBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShellController>(() => ShellController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<PantryController>(() => PantryController());
    Get.lazyPut<ShoppingController>(() => ShoppingController());
    Get.lazyPut<FavoritesController>(() => FavoritesController());
  }
}
