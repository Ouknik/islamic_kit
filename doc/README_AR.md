# دليل المطور - Islamic Kit

## نظرة عامة

**Islamic Kit** هي مكتبة Flutter شاملة مصممة لتسهيل إضافة المحتوى الإسلامي إلى أي تطبيق Flutter دون الحاجة لتصميم واجهة مستخدم معقدة أو منطق برمجي متشعب.

## الميزات الرئيسية

### 📖 وحدة القرآن الكريم
- النص الكامل للقرآن الكريم (يعمل بدون إنترنت)
- هيكلة السور والآيات
- إمكانية البحث في القرآن
- نظام الورد اليومي

### 🕌 وحدة مواقيت الصلاة
- حساب دقيق لمواقيت الصلاة
- دعم طرق حساب متعددة:
  - رابطة العالم الإسلامي
  - أم القرى (السعودية)
  - الهيئة المصرية العامة
  - ISNA (أمريكا الشمالية)
  - جامعة العلوم الإسلامية كراتشي
  - معهد الجيوفيزياء طهران
- إشعارات تلقائية لأوقات الصلاة

### 📿 وحدة الأذكار
- أذكار الصباح
- أذكار المساء
- أذكار بعد الصلاة
- أذكار النوم
- تذكيرات تلقائية

### 📜 وحدة الأحاديث النبوية
- إشعارات يومية للأحاديث
- مجموعة الأربعين النووية
- ترجمات متعددة اللغات

### 🔔 نظام الإشعارات
- إشعارات محلية (تعمل حتى عند إغلاق التطبيق)
- جدولة ذكية بناءً على:
  - مواقيت الصلاة
  - تفضيلات المستخدم
  - الأوقات المحددة

## التثبيت

أضف المكتبة إلى ملف `pubspec.yaml`:

```yaml
dependencies:
  islamic_kit: ^1.0.0
```

ثم قم بتشغيل:
```bash
flutter pub get
```

## الاستخدام الأساسي

### الإعداد البسيط (بدون إعدادات)

```dart
import 'package:flutter/material.dart';
import 'package:islamic_kit/islamic_kit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // تهيئة Islamic Kit
  await IslamicKit.autoInit();
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تطبيقي')),
      body: Center(child: Text('مرحباً!')),
    );
  }
}
```

هذا كل شيء! المكتبة ستقوم بـ:
1. ✅ اكتشاف أول تشغيل للتطبيق
2. ✅ عرض شاشات الترحيب
3. ✅ حفظ قرارات المستخدم
4. ✅ جدولة الإشعارات
5. ✅ إدارة كل شيء داخلياً

## الاستخدام المتقدم

للمطورين الذين يريدون المزيد من التحكم:

```dart
// فحص تفضيلات المستخدم
final config = IslamicKit.getUserPreferences();

// تفعيل/تعطيل ميزات محددة
await IslamicKit.enablePrayerReminders();
await IslamicKit.disablePrayerReminders();
await IslamicKit.enableAdhkar();
await IslamicKit.disableAdhkar();

// تغيير اللغة
await IslamicKit.setLanguage('ar'); // ar, en, fr

// إعادة تعيين شاشة الترحيب (للاختبار)
await IslamicKit.resetOnboarding();

// التهيئة بإعدادات مخصصة
await IslamicKit.autoInit(
  config: IslamicKitConfig(
    defaultLanguage: 'ar',
    enablePrayerReminders: true,
    enableAdhkarReminders: true,
    enableQuranWird: true,
    enableDailyHadith: true,
    calculationMethod: PrayerCalculationMethod.ummAlQura,
  ),
);
```

## دعم اللغات

- 🇸🇦 العربية
- 🇬🇧 الإنجليزية
- 🇫🇷 الفرنسية

## دعم المنصات

- ✅ iOS
- ✅ Android
- 🚧 الويب (قريباً)
- 🚧 macOS (قريباً)
- 🚧 Windows (قريباً)
- 🚧 Linux (قريباً)

## API الرئيسية

### التهيئة
- `IslamicKit.autoInit()` - تهيئة المكتبة
- `IslamicKit.shouldShowOnboarding()` - التحقق من الحاجة لعرض الترحيب
- `IslamicKit.showOnboarding()` - عرض شاشات الترحيب

### إدارة الميزات
- `IslamicKit.enablePrayerReminders()` - تفعيل تذكيرات الصلاة
- `IslamicKit.disablePrayerReminders()` - تعطيل تذكيرات الصلاة
- `IslamicKit.enableAdhkar()` - تفعيل تذكيرات الأذكار
- `IslamicKit.disableAdhkar()` - تعطيل تذكيرات الأذكار

### الإعدادات
- `IslamicKit.getUserPreferences()` - الحصول على إعدادات المستخدم
- `IslamicKit.setLanguage()` - تغيير اللغة
- `IslamicKit.getLanguage()` - الحصول على اللغة الحالية
- `IslamicKit.resetOnboarding()` - إعادة تعيين الترحيب

## الخدمات المتاحة

### QuranService
```dart
// الحصول على ورد اليوم
final wird = QuranService.getDailyWird(DateTime.now());

// الحصول على بيانات القرآن
final quranData = QuranService.quranData;
```

### AdhkarService
```dart
// الحصول على أذكار الصباح
final morningAdhkar = AdhkarService.getAdhkar(AdhkarType.morning);

// الحصول على ذكر عشوائي
final randomAdhkar = AdhkarService.getRandomAdhkar();
```

### HadithService
```dart
// الحصول على حديث اليوم
final dailyHadith = HadithService.getDailyHadith(DateTime.now());

// الحصول على حديث عشوائي
final randomHadith = HadithService.getRandomHadith();
```

### PrayerTimesCalculator
```dart
final prayerTimes = PrayerTimesCalculator.calculatePrayerTimes(
  date: DateTime.now(),
  latitude: 21.4225,
  longitude: 39.8262,
  timezone: 3.0,
  parameters: PrayerCalculationParameters.ummAlQura,
);
```

## المساهمة

المساهمات مرحب بها! لا تتردد في إرسال Pull Request.

## الترخيص

هذا المشروع مرخص بموجب رخصة MIT - راجع ملف [LICENSE](LICENSE) للحصول على التفاصيل.

## التواصل

للأسئلة أو الدعم، يرجى فتح issue على GitHub.

---

صُنع بـ ❤️ للأمة الإسلامية
