import 'package:get/get.dart';

/// Controls the active tab in the persistent bottom navigation shell.
class ShellController extends GetxController {
  final RxInt currentIndex = 0.obs;

  void switchTab(int index) {
    currentIndex.value = index;
  }
}
