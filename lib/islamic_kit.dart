import 'package:flutter/material.dart';
import 'src/core/islamic_kit_config.dart';
import 'src/core/storage_manager.dart';
import 'src/core/notification_manager.dart';
import 'src/ui/onboarding_welcome_screen.dart';
import 'src/ui/onboarding_preferences_screen.dart';
import 'src/features/quran_service.dart';
import 'src/features/hadith_service.dart';

export 'src/core/islamic_kit_config.dart';
export 'src/features/prayer_times_calculator.dart';
export 'src/features/quran_service.dart';
export 'src/features/adhkar_service.dart';
export 'src/features/hadith_service.dart';
export 'src/l10n/app_localizations.dart';

/// Islamic Kit - Main Entry Point
class IslamicKit {
  static final IslamicKit _instance = IslamicKit._internal();
  factory IslamicKit() => _instance;
  IslamicKit._internal();

  final StorageManager _storageManager = StorageManager();
  final NotificationManager _notificationManager = NotificationManager();
  
  bool _initialized = false;
  IslamicKitConfig? _config;
  String _languageCode = 'en';

  /// Auto-initialize Islamic Kit
  /// Call this in main() before runApp()
  static Future<void> autoInit({
    IslamicKitConfig? config,
    String? languageCode,
  }) async {
    final instance = IslamicKit();
    await instance._initialize(config: config, languageCode: languageCode);
  }

  Future<void> _initialize({
    IslamicKitConfig? config,
    String? languageCode,
  }) async {
    if (_initialized) return;

    // Initialize storage
    await _storageManager.initialize();

    // Initialize notifications
    await _notificationManager.initialize();
    await _notificationManager.requestPermissions();

    // Load saved language or use provided
    _languageCode = languageCode ?? _storageManager.getLanguage();

    // Load saved config or use provided
    _config = config ?? _storageManager.getConfig() ?? const IslamicKitConfig();

    // Initialize services
    await QuranService.initialize();

    _initialized = true;
  }

  /// Check if onboarding should be shown
  static bool shouldShowOnboarding() {
    final instance = IslamicKit();
    final state = instance._storageManager.getOnboardingState();
    return state == OnboardingState.notAsked || state == OnboardingState.remindLater;
  }

  /// Show onboarding flow
  static Future<void> showOnboarding(BuildContext context) async {
    final instance = IslamicKit();
    
    if (!instance._initialized) {
      await instance._initialize();
    }

    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (context) => OnboardingWelcomeScreen(
          storageManager: instance._storageManager,
          languageCode: instance._languageCode,
          onAccepted: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => OnboardingPreferencesScreen(
                  storageManager: instance._storageManager,
                  languageCode: instance._languageCode,
                  onComplete: (config) async {
                    await instance._onboardingCompleted(config);
                    Navigator.of(context).pop(true);
                  },
                ),
              ),
            );
          },
          onDeclined: () async {
            await instance._storageManager.saveOnboardingState(OnboardingState.declined);
            Navigator.of(context).pop(false);
          },
          onRemindLater: () async {
            await instance._storageManager.saveOnboardingState(OnboardingState.remindLater);
            Navigator.of(context).pop(false);
          },
        ),
        fullscreenDialog: true,
      ),
    );
  }

  Future<void> _onboardingCompleted(IslamicKitConfig config) async {
    // Save onboarding state
    await _storageManager.saveOnboardingState(OnboardingState.accepted);
    
    // Save configuration
    await _storageManager.saveConfig(config);
    _config = config;

    // Schedule notifications based on preferences
    await _scheduleNotifications(config);
  }

  Future<void> _scheduleNotifications(IslamicKitConfig config) async {
    final now = DateTime.now();

    // Schedule prayer time notifications
    if (config.enablePrayerReminders) {
      await _schedulePrayerTimeNotifications(now);
    }

    // Schedule adhkar notifications
    if (config.enableAdhkarReminders) {
      await _scheduleAdhkarNotifications(now);
    }

    // Schedule Quran wird notifications
    if (config.enableQuranWird) {
      await _scheduleQuranNotifications(now);
    }

    // Schedule hadith notifications
    if (config.enableDailyHadith) {
      await _scheduleHadithNotifications(now);
    }
  }

  Future<void> _schedulePrayerTimeNotifications(DateTime date) async {
    // Sample implementation - in real app, calculate actual prayer times
    final prayers = {
      'fajr': DateTime(date.year, date.month, date.day, 5, 30),
      'dhuhr': DateTime(date.year, date.month, date.day, 12, 30),
      'asr': DateTime(date.year, date.month, date.day, 15, 45),
      'maghrib': DateTime(date.year, date.month, date.day, 18, 15),
      'isha': DateTime(date.year, date.month, date.day, 19, 45),
    };

    int id = 1000;
    for (final entry in prayers.entries) {
      if (entry.value.isAfter(DateTime.now())) {
        await _notificationManager.schedulePrayerNotification(
          id: id++,
          prayerName: entry.key,
          scheduledTime: entry.value,
          languageCode: _languageCode,
        );
      }
    }
  }

  Future<void> _scheduleAdhkarNotifications(DateTime date) async {
    // Morning adhkar at 7 AM
    final morningTime = DateTime(date.year, date.month, date.day, 7, 0);
    if (morningTime.isAfter(DateTime.now())) {
      await _notificationManager.scheduleAdhkarNotification(
        id: 2000,
        adhkarType: 'morning',
        scheduledTime: morningTime,
        languageCode: _languageCode,
      );
    }

    // Evening adhkar at 5 PM
    final eveningTime = DateTime(date.year, date.month, date.day, 17, 0);
    if (eveningTime.isAfter(DateTime.now())) {
      await _notificationManager.scheduleAdhkarNotification(
        id: 2001,
        adhkarType: 'evening',
        scheduledTime: eveningTime,
        languageCode: _languageCode,
      );
    }
  }

  Future<void> _scheduleQuranNotifications(DateTime date) async {
    // Daily Quran reminder at 9 AM
    final quranTime = DateTime(date.year, date.month, date.day, 9, 0);
    if (quranTime.isAfter(DateTime.now())) {
      await _notificationManager.scheduleQuranNotification(
        id: 3000,
        scheduledTime: quranTime,
        languageCode: _languageCode,
      );
    }
  }

  Future<void> _scheduleHadithNotifications(DateTime date) async {
    // Daily hadith at 8 AM
    final hadithTime = DateTime(date.year, date.month, date.day, 8, 0);
    if (hadithTime.isAfter(DateTime.now())) {
      final hadith = HadithService.getDailyHadith(date);
      await _notificationManager.scheduleHadithNotification(
        id: 4000,
        hadithText: hadith.getTranslation(_languageCode),
        scheduledTime: hadithTime,
        languageCode: _languageCode,
      );
    }
  }

  /// Enable prayer reminders
  static Future<void> enablePrayerReminders() async {
    final instance = IslamicKit();
    if (instance._config != null) {
      final newConfig = instance._config!.copyWith(enablePrayerReminders: true);
      await instance._storageManager.saveConfig(newConfig);
      instance._config = newConfig;
      await instance._schedulePrayerTimeNotifications(DateTime.now());
    }
  }

  /// Disable prayer reminders
  static Future<void> disablePrayerReminders() async {
    final instance = IslamicKit();
    if (instance._config != null) {
      final newConfig = instance._config!.copyWith(enablePrayerReminders: false);
      await instance._storageManager.saveConfig(newConfig);
      instance._config = newConfig;
      for (int i = 1000; i < 2000; i++) {
        await instance._notificationManager.cancelNotification(i);
      }
    }
  }

  /// Enable adhkar reminders
  static Future<void> enableAdhkar() async {
    final instance = IslamicKit();
    if (instance._config != null) {
      final newConfig = instance._config!.copyWith(enableAdhkarReminders: true);
      await instance._storageManager.saveConfig(newConfig);
      instance._config = newConfig;
      await instance._scheduleAdhkarNotifications(DateTime.now());
    }
  }

  /// Disable adhkar reminders
  static Future<void> disableAdhkar() async {
    final instance = IslamicKit();
    if (instance._config != null) {
      final newConfig = instance._config!.copyWith(enableAdhkarReminders: false);
      await instance._storageManager.saveConfig(newConfig);
      instance._config = newConfig;
      for (int i = 2000; i < 3000; i++) {
        await instance._notificationManager.cancelNotification(i);
      }
    }
  }

  /// Get user preferences
  static IslamicKitConfig? getUserPreferences() {
    return IslamicKit()._config;
  }

  /// Reset onboarding
  static Future<void> resetOnboarding() async {
    await IslamicKit()._storageManager.resetOnboarding();
  }

  /// Set language
  static Future<void> setLanguage(String languageCode) async {
    final instance = IslamicKit();
    instance._languageCode = languageCode;
    await instance._storageManager.saveLanguage(languageCode);
  }

  /// Get current language
  static String getLanguage() {
    return IslamicKit()._languageCode;
  }
}
