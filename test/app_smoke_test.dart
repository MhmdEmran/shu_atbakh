// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shu_atbakh/app/services/cooking_timer_service.dart';
import 'package:shu_atbakh/app/services/kitchen_state_service.dart';
import 'package:shu_atbakh/app/services/recipe_search_service.dart';
import 'package:shu_atbakh/main.dart';

void main() {
  setUp(() async {
    Get.reset();
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await Get.putAsync<KitchenStateService>(() => KitchenStateService().init());
    Get.put<RecipeSearchService>(RecipeSearchService(), permanent: true);
    Get.put<CookingTimerService>(CookingTimerService(), permanent: true);
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('Phone viewport smoke test across all tabs and recipe detail navigation',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 786);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ShuAtbakhApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // 1. Home renders header, search input, surprise button, and recipe cards
    expect(find.text('شو أطبخ اليوم؟'), findsOneWidget);
    expect(find.text('فاجئني بطبخة'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('شكشوكة'), findsOneWidget);

    // 2. Scrolling Home throws zero exceptions
    await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // Scroll back up so فاجئني بطبخة is visible
    await tester.drag(find.byType(CustomScrollView).first, const Offset(0, 400));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // 3. Tapping فاجئني بطبخة opens Recipe Detail with ingredients, steps, and Back button
    await tester.tap(find.text('فاجئني بطبخة'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    expect(find.text('رجوع'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('المكونات'), 200);
    expect(find.text('المكونات'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('طريقة التحضير'), 200);
    expect(find.text('طريقة التحضير'), findsOneWidget);

    // 4. Tapping Back button returns cleanly to Home with recipes still visible
    await tester.tap(find.text('رجوع'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('شو أطبخ اليوم؟'), findsOneWidget);

    // 5. Switch across all 4 bottom nav tabs
    await tester.tap(find.text('مطبخي'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('شو عندك بالثلاجة؟'), findsOneWidget);

    // 6. Select a pantry preset in مطبخي and jump back to الوصفات
    await tester.tap(find.text('ثلاجة طالب سريعة'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('المشتريات'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('قائمة المشتريات'), findsOneWidget);

    await tester.tap(find.text('المفضلة'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('مفضّلتي'), findsOneWidget);

    await tester.tap(find.text('الوصفات'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('جاهزة الآن ١٠٠٪'), findsOneWidget);
  });
}
