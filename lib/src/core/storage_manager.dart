import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'islamic_kit_config.dart';

/// Storage Manager for Islamic Kit
class StorageManager {
  static const String _onboardingStateKey = 'islamic_kit_onboarding_state';
  static const String _configKey = 'islamic_kit_config';
  static const String _languageKey = 'islamic_kit_language';
  
  late final SharedPreferences _prefs;
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    _prefs = await SharedPreferences.getInstance();
    _initialized = true;
  }

  /// Onboarding State
  Future<void> saveOnboardingState(OnboardingState state) async {
    await _prefs.setInt(_onboardingStateKey, state.index);
  }

  OnboardingState getOnboardingState() {
    final index = _prefs.getInt(_onboardingStateKey);
    if (index == null) return OnboardingState.notAsked;
    return OnboardingState.values[index];
  }

  /// Configuration
  Future<void> saveConfig(IslamicKitConfig config) async {
    final json = jsonEncode(config.toJson());
    await _prefs.setString(_configKey, json);
  }

  IslamicKitConfig? getConfig() {
    final json = _prefs.getString(_configKey);
    if (json == null) return null;
    final map = jsonDecode(json) as Map<String, dynamic>;
    return IslamicKitConfig.fromJson(map);
  }

  /// Language
  Future<void> saveLanguage(String languageCode) async {
    await _prefs.setString(_languageKey, languageCode);
  }

  String getLanguage() {
    return _prefs.getString(_languageKey) ?? 'en';
  }

  /// Clear all data
  Future<void> clearAll() async {
    await _prefs.remove(_onboardingStateKey);
    await _prefs.remove(_configKey);
    await _prefs.remove(_languageKey);
  }

  /// Reset onboarding (for testing)
  Future<void> resetOnboarding() async {
    await _prefs.remove(_onboardingStateKey);
  }
}
