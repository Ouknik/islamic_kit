# Islamic Kit - Project Overview

## 📋 Project Structure

```
islamic_kit/
├── lib/
│   ├── islamic_kit.dart              # Main entry point & exports
│   └── src/
│       ├── core/                     # Core functionality
│       │   ├── islamic_kit_config.dart
│       │   ├── storage_manager.dart
│       │   └── notification_manager.dart
│       ├── features/                 # Feature modules
│       │   ├── prayer_times_calculator.dart
│       │   ├── quran_service.dart
│       │   ├── adhkar_service.dart
│       │   └── hadith_service.dart
│       ├── l10n/                     # Localization
│       │   └── app_localizations.dart
│       ├── ui/                       # User Interface
│       │   ├── onboarding_welcome_screen.dart
│       │   └── onboarding_preferences_screen.dart
│       └── data/                     # Data models (future)
├── test/
│   └── islamic_kit_test.dart         # Unit tests
├── example/
│   └── main.dart                     # Example app
├── docs/
│   ├── README_AR.md                  # Arabic documentation
│   └── README_FR.md                  # French documentation
├── assets/                           # Assets folder
├── pubspec.yaml                      # Dependencies
├── README.md                         # Main documentation
├── CHANGELOG.md                      # Version history
└── LICENSE                           # MIT License

```

## 🎯 Core Components

### 1. Islamic Kit (Main Class)
**File**: `lib/islamic_kit.dart`

The main entry point and facade for the entire SDK. Provides:
- Automatic initialization
- Onboarding management
- Feature toggling
- Language management
- User preferences

**Key Methods**:
```dart
IslamicKit.autoInit()              // Initialize SDK
IslamicKit.showOnboarding()        // Show onboarding
IslamicKit.enablePrayerReminders() // Enable prayers
IslamicKit.setLanguage()           // Change language
```

### 2. Configuration System
**File**: `lib/src/core/islamic_kit_config.dart`

Manages SDK configuration:
- Default language
- Feature flags (prayers, adhkar, quran, hadith)
- Prayer calculation method
- Serialization to/from JSON

### 3. Storage Manager
**File**: `lib/src/core/storage_manager.dart`

Handles persistent storage using SharedPreferences:
- Onboarding state
- User configuration
- Language preference
- Data persistence

### 4. Notification Manager
**File**: `lib/src/core/notification_manager.dart`

Manages all notifications:
- Prayer time notifications
- Adhkar reminders
- Quran wird reminders
- Hadith notifications
- Scheduling & cancellation

## 📚 Feature Modules

### 1. Prayer Times Calculator
**File**: `lib/src/features/prayer_times_calculator.dart`

Calculates prayer times using astronomical algorithms:
- Supports 6 calculation methods
- Offline calculation
- Julian date calculation
- Sun declination & equation of time

**Calculation Methods**:
- Muslim World League
- Umm Al-Qura (Saudi Arabia)
- Egyptian General Authority
- ISNA (North America)
- University of Islamic Sciences, Karachi
- Institute of Geophysics, Tehran

### 2. Quran Service
**File**: `lib/src/features/quran_service.dart`

Provides Quran functionality:
- Surah and ayah models
- Search functionality
- Daily wird calculation
- Multi-language support (structure ready)

### 3. Adhkar Service
**File**: `lib/src/features/adhkar_service.dart`

Manages Islamic remembrances:
- Morning adhkar
- Evening adhkar
- After prayer adhkar
- Sleep adhkar
- Random adhkar selection

**Data Structure**:
- Arabic text
- Transliteration
- English & French translations
- Repetition count
- References

### 4. Hadith Service
**File**: `lib/src/features/hadith_service.dart`

Provides hadith content:
- Forty Nawawi collection
- Daily hadith selection
- Random hadith
- Multi-language translations

## 🌍 Localization System

**File**: `lib/src/l10n/app_localizations.dart`

Complete i18n support for:
- **Arabic** (العربية)
- **English**
- **French** (Français)

**Translations include**:
- UI strings
- Onboarding messages
- Feature names
- Notification texts
- Prayer names
- General terms

## 🎨 User Interface

### 1. Onboarding Welcome Screen
**File**: `lib/src/ui/onboarding_welcome_screen.dart`

First-time user experience:
- Welcome message
- Feature introduction
- User choice: Accept / Remind Later / Decline
- Beautiful, clean design
- Multi-language support

### 2. Onboarding Preferences Screen
**File**: `lib/src/ui/onboarding_preferences_screen.dart`

Feature selection:
- Prayer time reminders
- Adhkar reminders
- Quran wird
- Daily hadith
- Salawat reminders
- Checkbox interface
- Visual feedback

## 📦 Dependencies

### Production Dependencies
- `flutter`: SDK
- `shared_preferences: ^2.2.2` - Local storage
- `flutter_local_notifications: ^17.0.0` - Notifications

### Development Dependencies
- `flutter_test`: SDK
- `flutter_lints: ^5.0.0` - Code quality

## 🔧 Technical Details

### Architecture Pattern
- **Singleton Pattern**: Main IslamicKit class
- **Service Pattern**: Feature services (Quran, Adhkar, Hadith)
- **Repository Pattern**: Storage management
- **Facade Pattern**: IslamicKit provides simple API

### State Management
- Internal state management
- SharedPreferences for persistence
- No external state management required

### Offline-First
- All features work offline
- Data stored locally
- No internet required

## 🚀 Usage Flow

1. **Initialization**
   ```dart
   await IslamicKit.autoInit();
   ```

2. **Check Onboarding**
   ```dart
   if (IslamicKit.shouldShowOnboarding()) {
     IslamicKit.showOnboarding(context);
   }
   ```

3. **User Interaction**
   - User sees welcome screen
   - User chooses preferences
   - Preferences saved automatically

4. **Automatic Scheduling**
   - Notifications scheduled based on preferences
   - Prayer times calculated
   - Adhkar reminders set
   - Quran & Hadith notifications scheduled

## 🎯 Design Principles

1. **Zero Configuration**: Works out of the box
2. **Non-Intrusive**: Doesn't interfere with app
3. **Plug & Play**: Just initialize and go
4. **User Control**: User decides what to enable
5. **Beautiful UI**: Pre-built screens
6. **Multi-language**: Built-in i18n
7. **Offline**: No internet required

## 📈 Future Enhancements

### Planned Features
- [ ] Complete Quran data integration
- [ ] Qibla direction
- [ ] Islamic calendar (Hijri)
- [ ] Hijri date converter
- [ ] More hadith collections
- [ ] Tafsir (Quran interpretation)
- [ ] Audio recitations
- [ ] Bookmarking system
- [ ] Reading progress tracking

### Platform Support
- [x] Android
- [x] iOS
- [ ] Web
- [ ] macOS
- [ ] Windows
- [ ] Linux

## 🧪 Testing

Current test coverage:
- Configuration tests
- Service tests (Quran, Adhkar, Hadith)
- Localization tests
- Prayer calculation tests

## 📄 Documentation

- `README.md` - English (main)
- `docs/README_AR.md` - Arabic
- `docs/README_FR.md` - French
- `CHANGELOG.md` - Version history
- Inline code documentation
- Example app in `example/`

## 🤝 Contributing

Contributions welcome:
1. Fork the repository
2. Create feature branch
3. Add tests
4. Submit pull request

## 📝 License

MIT License - See LICENSE file

---

**Made with ❤️ for the Muslim Ummah**

Version: 1.0.0  
Last Updated: January 11, 2026
