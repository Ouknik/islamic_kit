# Islamic Kit

**Plug-and-Play Islamic SDK for Flutter Apps**

## Overview

**Islamic Kit** is a comprehensive Flutter library that allows any mobile application to seamlessly offer Islamic features to users without forcing developers to design UI or complex logic.

The SDK works like a permission system:
- ✅ **Zero Configuration Required** - Just install and initialize
- 🎨 **Pre-built Beautiful UI** - Complete onboarding screens included
- 🌍 **Multi-language Support** - Arabic, English, and French
- 📿 **Comprehensive Features** - Quran, Prayer Times, Adhkar, Hadith
- 🔔 **Smart Notifications** - Automatic scheduling based on user preferences
- 🚀 **Plug & Play** - Works in any Flutter app

## Features

### 📖 Quran Module
- Full Quran text (offline)
- Surah and ayah structure
- Search functionality
- Daily wird system

### 🕌 Prayer Times Module
- Accurate prayer time calculation
- Multiple calculation methods (Muslim World League, Umm Al-Qura, Egyptian, ISNA, etc.)
- Automatic prayer notifications

### 📿 Adhkar Module
- Morning, evening, after prayer, and sleep adhkar
- Automatic reminders

### 📜 Hadith Module
- Daily hadith notifications
- Forty Nawawi collection
- Multi-language translations

## Installation

```yaml
dependencies:
  islamic_kit: ^1.0.0
```

Then run:
```bash
flutter pub get
```

## Usage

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
    return MaterialApp(home: MyHomePage());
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
      appBar: AppBar(title: Text('My App')),
      body: Center(child: Text('Welcome!')),
    );
  }
}
```

## Advanced Usage

```dart
// Enable/disable features
await IslamicKit.enablePrayerReminders();
await IslamicKit.disableAdhkar();

// Change language
await IslamicKit.setLanguage('ar'); // ar, en, fr

// Get user preferences
final config = IslamicKit.getUserPreferences();
```

## Supported Languages

- 🇸🇦 Arabic (العربية)
- 🇬🇧 English
- 🇫🇷 French (Français)

## License

MIT License
