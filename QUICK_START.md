# 🚀 Quick Start Guide - Islamic Kit

## التثبيت السريع

### 1. أضف المكتبة
في ملف `pubspec.yaml`:
```yaml
dependencies:
  islamic_kit: ^1.0.0
```

### 2. قم بتحميل التبعيات
```bash
flutter pub get
```

### 3. استخدم المكتبة

#### الطريقة الأسهل (3 خطوات فقط!)

**الخطوة 1**: قم بالتهيئة في `main()`
```dart
import 'package:islamic_kit/islamic_kit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await IslamicKit.autoInit();  // ✅ سطر واحد فقط!
  runApp(MyApp());
}
```

**الخطوة 2**: تحقق من Onboarding
```dart
@override
void initState() {
  super.initState();
  _checkOnboarding();
}

Future<void> _checkOnboarding() async {
  if (IslamicKit.shouldShowOnboarding()) {
    await Future.delayed(Duration(seconds: 1));
    IslamicKit.showOnboarding(context);
  }
}
```

**الخطوة 3**: استمتع! 🎉
المكتبة ستقوم بكل شيء تلقائياً:
- ✅ عرض شاشات الترحيب
- ✅ حفظ التفضيلات
- ✅ جدولة الإشعارات
- ✅ تشغيل جميع الميزات

---

## 🎯 أمثلة سريعة

### مثال 1: تطبيق كامل (نسخ ولصق)

```dart
import 'package:flutter/material.dart';
import 'package:islamic_kit/islamic_kit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await IslamicKit.autoInit();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Islamic App',
      theme: ThemeData(primarySwatch: Colors.green),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    _checkOnboarding();
  }

  Future<void> _checkOnboarding() async {
    await Future.delayed(Duration(seconds: 1));
    if (IslamicKit.shouldShowOnboarding()) {
      IslamicKit.showOnboarding(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Islamic App')),
      body: Center(
        child: Text('مرحباً بك في تطبيقي الإسلامي'),
      ),
    );
  }
}
```

### مثال 2: تخصيص اللغة

```dart
// باللغة العربية
await IslamicKit.autoInit(
  config: IslamicKitConfig(defaultLanguage: 'ar'),
);

// باللغة الإنجليزية
await IslamicKit.autoInit(
  config: IslamicKitConfig(defaultLanguage: 'en'),
);

// باللغة الفرنسية
await IslamicKit.autoInit(
  config: IslamicKitConfig(defaultLanguage: 'fr'),
);
```

### مثال 3: تخصيص الميزات

```dart
await IslamicKit.autoInit(
  config: IslamicKitConfig(
    defaultLanguage: 'ar',
    enablePrayerReminders: true,     // ✅ تفعيل مواقيت الصلاة
    enableAdhkarReminders: true,     // ✅ تفعيل الأذكار
    enableQuranWird: true,           // ✅ تفعيل ورد القرآن
    enableDailyHadith: false,        // ❌ تعطيل الأحاديث
    calculationMethod: PrayerCalculationMethod.ummAlQura,
  ),
);
```

### مثال 4: التحكم في الميزات بعد التشغيل

```dart
// تفعيل مواقيت الصلاة
await IslamicKit.enablePrayerReminders();

// تعطيل الأذكار
await IslamicKit.disableAdhkar();

// تغيير اللغة
await IslamicKit.setLanguage('ar');

// إعادة تشغيل Onboarding (للاختبار)
await IslamicKit.resetOnboarding();
```

---

## 🎨 أمثلة الواجهة

### إضافة زر للإعدادات

```dart
ElevatedButton(
  onPressed: () => IslamicKit.showOnboarding(context),
  child: Text('إعدادات المحتوى الإسلامي'),
),
```

### عرض التفضيلات الحالية

```dart
final config = IslamicKit.getUserPreferences();
print('Language: ${config?.defaultLanguage}');
print('Prayer Reminders: ${config?.enablePrayerReminders}');
```

---

## 📱 ما الذي ستحصل عليه؟

### تلقائياً بدون أي جهد:

1. **شاشة ترحيب جميلة** 🎨
   - تسأل المستخدم إذا كان مهتماً بالمحتوى الإسلامي
   - 3 خيارات: نعم، ذكرني لاحقاً، لا

2. **شاشة اختيار الميزات** ⚙️
   - مواقيت الصلاة ⏰
   - الأذكار 📿
   - ورد القرآن 📖
   - الأحاديث اليومية 📜
   - الصلاة على النبي ❤️

3. **إشعارات ذكية** 🔔
   - تُجدول تلقائياً حسب التفضيلات
   - تعمل حتى عند إغلاق التطبيق
   - لا تحتاج لأي إعداد

4. **متعدد اللغات** 🌍
   - العربية 🇸🇦
   - الإنجليزية 🇬🇧
   - الفرنسية 🇫🇷

---

## ⚡ نصائح سريعة

### ✅ افعل
```dart
// ✅ استخدم autoInit في البداية
await IslamicKit.autoInit();

// ✅ تحقق من Onboarding
if (IslamicKit.shouldShowOnboarding()) { ... }

// ✅ استخدم الإعدادات المخصصة
await IslamicKit.autoInit(config: myConfig);
```

### ❌ لا تفعل
```dart
// ❌ لا تنسى التهيئة
runApp(MyApp()); // خطأ! نسيت autoInit

// ❌ لا تتصل بـ showOnboarding بدون التحقق
IslamicKit.showOnboarding(context); // قد يظهر كل مرة!

// ❌ لا تغير اللغة قبل التهيئة
await IslamicKit.setLanguage('ar'); // خطأ!
await IslamicKit.autoInit(); // الترتيب خاطئ
```

---

## 🐛 حل المشاكل

### المشكلة: الإشعارات لا تعمل
```dart
// الحل: تأكد من طلب الأذونات
// المكتبة تفعل هذا تلقائياً في autoInit
// لكن إذا لم يعمل:
await IslamicKit.autoInit();
```

### المشكلة: Onboarding يظهر كل مرة
```dart
// الحل: تأكد من حفظ القرار
// المكتبة تفعل هذا تلقائياً
// إذا أردت إعادة تعيين:
await IslamicKit.resetOnboarding();
```

### المشكلة: اللغة لا تتغير
```dart
// الحل: غير اللغة بعد التهيئة
await IslamicKit.autoInit();
await IslamicKit.setLanguage('ar');
```

---

## 📚 موارد إضافية

- 📖 [التوثيق الكامل](README.md)
- 🇸🇦 [الدليل العربي](docs/README_AR.md)
- 🇫🇷 [Guide Français](docs/README_FR.md)
- 💻 [كود المثال](example/main.dart)
- 📊 [نظرة شاملة](PROJECT_OVERVIEW.md)

---

## ❓ أسئلة شائعة

**س: هل أحتاج لتصميم واجهة؟**  
ج: لا! كل شيء جاهز ومصمم.

**س: هل تعمل بدون إنترنت؟**  
ج: نعم! كل شيء يعمل offline.

**س: كم تأخذ من الوقت للإعداد؟**  
ج: أقل من دقيقة! فقط سطر واحد.

**س: هل يمكن تخصيص الألوان؟**  
ج: حالياً لا، لكن قريباً!

**س: ماذا عن الخصوصية؟**  
ج: كل البيانات محلية، لا يتم إرسال أي شيء!

---

## 🎉 ابدأ الآن!

1. أضف `islamic_kit: ^1.0.0` إلى pubspec.yaml
2. قم بـ `flutter pub get`
3. أضف `await IslamicKit.autoInit()` في main
4. استمتع! 🚀

**صُنع بـ ❤️ للأمة الإسلامية**
