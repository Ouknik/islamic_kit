/// Islamic Kit Configuration
class IslamicKitConfig {
  final String defaultLanguage;
  final bool enablePrayerReminders;
  final bool enableAdhkarReminders;
  final bool enableQuranWird;
  final bool enableDailyHadith;
  final bool enableSalawatReminders;
  final PrayerCalculationMethod calculationMethod;
  
  const IslamicKitConfig({
    this.defaultLanguage = 'en',
    this.enablePrayerReminders = true,
    this.enableAdhkarReminders = true,
    this.enableQuranWird = true,
    this.enableDailyHadith = true,
    this.enableSalawatReminders = true,
    this.calculationMethod = PrayerCalculationMethod.muslimWorldLeague,
  });

  IslamicKitConfig copyWith({
    String? defaultLanguage,
    bool? enablePrayerReminders,
    bool? enableAdhkarReminders,
    bool? enableQuranWird,
    bool? enableDailyHadith,
    bool? enableSalawatReminders,
    PrayerCalculationMethod? calculationMethod,
  }) {
    return IslamicKitConfig(
      defaultLanguage: defaultLanguage ?? this.defaultLanguage,
      enablePrayerReminders: enablePrayerReminders ?? this.enablePrayerReminders,
      enableAdhkarReminders: enableAdhkarReminders ?? this.enableAdhkarReminders,
      enableQuranWird: enableQuranWird ?? this.enableQuranWird,
      enableDailyHadith: enableDailyHadith ?? this.enableDailyHadith,
      enableSalawatReminders: enableSalawatReminders ?? this.enableSalawatReminders,
      calculationMethod: calculationMethod ?? this.calculationMethod,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'defaultLanguage': defaultLanguage,
      'enablePrayerReminders': enablePrayerReminders,
      'enableAdhkarReminders': enableAdhkarReminders,
      'enableQuranWird': enableQuranWird,
      'enableDailyHadith': enableDailyHadith,
      'enableSalawatReminders': enableSalawatReminders,
      'calculationMethod': calculationMethod.index,
    };
  }

  factory IslamicKitConfig.fromJson(Map<String, dynamic> json) {
    return IslamicKitConfig(
      defaultLanguage: json['defaultLanguage'] as String? ?? 'en',
      enablePrayerReminders: json['enablePrayerReminders'] as bool? ?? true,
      enableAdhkarReminders: json['enableAdhkarReminders'] as bool? ?? true,
      enableQuranWird: json['enableQuranWird'] as bool? ?? true,
      enableDailyHadith: json['enableDailyHadith'] as bool? ?? true,
      enableSalawatReminders: json['enableSalawatReminders'] as bool? ?? true,
      calculationMethod: PrayerCalculationMethod.values[json['calculationMethod'] as int? ?? 0],
    );
  }
}

/// Prayer calculation methods
enum PrayerCalculationMethod {
  muslimWorldLeague,
  ummAlQura,
  egyptian,
  isna,
  karachi,
  tehran,
}

/// Onboarding state
enum OnboardingState {
  notAsked,
  accepted,
  declined,
  remindLater,
}
