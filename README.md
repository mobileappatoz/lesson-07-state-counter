# Flutter الدرس 7 — State, setState · الحالة والـ setState

المشروع ده هو نهاية الدرس السابع: `StatefulWidget` و `State`، و `setState`، والعمر الكامل `initState` / `build` / `dispose`، و `mounted` بعد أي `await`، و lifting state up.

صفحة الدرس على الموقع: https://mobile-app-a-to-z.pages.dev/flutter-7/
القناة على يوتيوب: https://www.youtube.com/@MobileAppAtoZ

## اللي في المشروع

```
lib/
├── main.dart                      MaterialApp (عربي + RTL، زي الدرس 6)
├── screens/state_demo_page.dart   الشاشة: كل الحالة في كلاس الـ State
└── widgets/
    ├── counter_card.dart          عرض العداد + زرار الزيادة
    ├── favorite_button.dart       زرار المفضلة (أيقونة ولون حسب bool)
    ├── loading_panel.dart         حالة التحميل (مؤشر / بيانات / زرار)
    ├── lifted_counter.dart        الأب بيحتفظ بالقيمة، والاتنين بيقروا نفس الرقم
    └── lifted_child.dart          ولد بيقرا القيمة ويبلّغ الأب
```

- `counter` و `isFavorite` و `isLoading` كلهم في كلاس `_StateDemoPageState`، والتغيير بيحصل جوه `setState` بس.
- `TextEditingController` و `Timer.periodic` بيتعملوا في `initState`، وبيتقفلوا في `dispose`.
- `loadData` فيها `await` بره `setState`، وبعد الـ `await` فيه `if (!mounted) return;` قبل أي `setState`.
- `LiftedCounter` بيوضح lifting state up: القيمة عند الأب، والولاد بيقروها ويبلّغوه.

## المتطلبات

- Flutter SDK (Flutter 3.50.2 / Dart 3.14.2).
- Chrome للتشغيل من غير محاكي.

## التشغيل

```bash
flutter pub get
flutter run -d chrome
```

الاختبار والبناء:

```bash
flutter test
flutter build web
```

## جرّب بنفسك (تاسك الدرس)

1. اعمل شاشة فيها عداد: متغير `int` جوه كلاس الـ `State`، وزرار بيزوّد واحد جوه `setState`.
2. ضيف زرار مفضلة: متغير `bool` بيتقلب جوه `setState`، والأيقونة واللون بيتغيروا حسب القيمة.
3. ضيف حالة تحميل: متغير `isLoading`، ومؤشر تحميل بيظهر وهو `true`، والمحتوى لما ترجع `false`.
4. اعمل controller و timer في `initState`، واقفلهم في `dispose`.
5. اعمل method صغيرة (`increment` / `toggleFavorite`) وخلي كل استدعاءات `setState` جواها.
6. جرّب الغلطتين بنفسك: غيّر المتغير من غير `setState`، وبعدين غيّره بره `setState`، وشوف الفرق في الشاشة.
7. اعمل `await` لطلب بيانات، وحط `mounted` قبل `setState`، وقفل الشاشة وإنت لسه بتجيب البيانات.

## ملاحظات

- `setState` بتعيد بناء الـ widget واللي جواه. لو الحالة كبيرة وبتلمس حتة صغيرة، افصل الجزء اللي بيتغير في widget لوحده.
- `const` في الأبناء اللي مش بتتغير أرخص تحسين: الفريمورك بيتخطى إعادة بناء الـ widget اللي مرجعها ما اتغيرش.
- hot reload بيحافظ على الحالة، و hot restart بيرجّع كل حاجة لأول قيمة (العداد بيرجع صفر، وده طبيعي).

## النسخة والاستيراد

- المشروع اتعمل واتجرب على **Flutter 3.50.2** و **Dart 3.14.2** (`flutter analyze` و `flutter test` و `flutter build web` كلهم نضاف).
- الاستيراد هنا `package:material_ui/material_ui.dart`، وده اللي `flutter create` بيولّده في Flutter 3.50 (اتفصل عن `package:flutter/material.dart` اللي بقى deprecated).
- لو نسخة فلتر عندك أقدم (قبل 3.47) استبدل الاستيراد بـ `package:flutter/material.dart`، وشيل `material_ui` من `pubspec.yaml`.
