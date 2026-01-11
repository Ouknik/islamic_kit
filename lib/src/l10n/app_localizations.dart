/// Islamic Kit Localization
/// Supports Arabic, English, and French
class AppLocalizations {
  final String languageCode;

  AppLocalizations(this.languageCode);

  static AppLocalizations of(String languageCode) {
    return AppLocalizations(languageCode);
  }

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Onboarding
      'onboarding_title': 'Islamic Content',
      'onboarding_message': 'Would you like to receive Islamic content such as Quran, prayer times, and daily reminders inside this app?',
      'yes_interested': 'Yes, I\'m interested',
      'remind_later': 'Remind me later',
      'not_interested': 'No, I\'m not interested',
      
      // Preferences
      'choose_features': 'Choose what you want to receive:',
      'prayer_times': 'Prayer time reminders',
      'morning_evening_adhkar': 'Morning & evening adhkar',
      'daily_quran': 'Daily Quran wird',
      'daily_hadith': 'Daily hadith',
      'salawat_reminders': 'Salawat reminders',
      'activate_features': 'Activate selected features',
      
      // Prayer times
      'fajr': 'Fajr',
      'dhuhr': 'Dhuhr',
      'asr': 'Asr',
      'maghrib': 'Maghrib',
      'isha': 'Isha',
      'sunrise': 'Sunrise',
      
      // Adhkar
      'morning_adhkar': 'Morning Adhkar',
      'evening_adhkar': 'Evening Adhkar',
      'after_prayer_adhkar': 'After Prayer Adhkar',
      'sleep_adhkar': 'Sleep Adhkar',
      
      // Notifications
      'prayer_notification_title': 'Prayer Time',
      'prayer_notification_body': 'It\'s time for {{prayer}} prayer',
      'adhkar_notification_title': 'Adhkar Reminder',
      'adhkar_notification_body': 'Time for {{type}} adhkar',
      'quran_notification_title': 'Quran Wird',
      'quran_notification_body': 'Have you read your daily Quran portion?',
      'hadith_notification_title': 'Daily Hadith',
      
      // General
      'settings': 'Settings',
      'language': 'Language',
      'about': 'About',
      'cancel': 'Cancel',
      'save': 'Save',
      'done': 'Done',
    },
    'ar': {
      // Onboarding
      'onboarding_title': 'المحتوى الإسلامي',
      'onboarding_message': 'هل ترغب في تلقي محتوى إسلامي مثل القرآن ومواقيت الصلاة والتذكيرات اليومية داخل هذا التطبيق؟',
      'yes_interested': 'نعم، أنا مهتم',
      'remind_later': 'ذكرني لاحقاً',
      'not_interested': 'لا، لست مهتماً',
      
      // Preferences
      'choose_features': 'اختر ما تريد استقباله:',
      'prayer_times': 'تذكيرات مواقيت الصلاة',
      'morning_evening_adhkar': 'أذكار الصباح والمساء',
      'daily_quran': 'ورد القرآن اليومي',
      'daily_hadith': 'حديث يومي',
      'salawat_reminders': 'تذكيرات الصلاة على النبي',
      'activate_features': 'تفعيل الميزات المحددة',
      
      // Prayer times
      'fajr': 'الفجر',
      'dhuhr': 'الظهر',
      'asr': 'العصر',
      'maghrib': 'المغرب',
      'isha': 'العشاء',
      'sunrise': 'الشروق',
      
      // Adhkar
      'morning_adhkar': 'أذكار الصباح',
      'evening_adhkar': 'أذكار المساء',
      'after_prayer_adhkar': 'أذكار بعد الصلاة',
      'sleep_adhkar': 'أذكار النوم',
      
      // Notifications
      'prayer_notification_title': 'وقت الصلاة',
      'prayer_notification_body': 'حان وقت صلاة {{prayer}}',
      'adhkar_notification_title': 'تذكير بالأذكار',
      'adhkar_notification_body': 'حان وقت أذكار {{type}}',
      'quran_notification_title': 'ورد القرآن',
      'quran_notification_body': 'هل قرأت ورد القرآن اليومي؟',
      'hadith_notification_title': 'حديث اليوم',
      
      // General
      'settings': 'الإعدادات',
      'language': 'اللغة',
      'about': 'عن التطبيق',
      'cancel': 'إلغاء',
      'save': 'حفظ',
      'done': 'تم',
    },
    'fr': {
      // Onboarding
      'onboarding_title': 'Contenu Islamique',
      'onboarding_message': 'Souhaitez-vous recevoir du contenu islamique tel que le Coran, les heures de prière et des rappels quotidiens dans cette application ?',
      'yes_interested': 'Oui, je suis intéressé',
      'remind_later': 'Me rappeler plus tard',
      'not_interested': 'Non, je ne suis pas intéressé',
      
      // Preferences
      'choose_features': 'Choisissez ce que vous souhaitez recevoir :',
      'prayer_times': 'Rappels des heures de prière',
      'morning_evening_adhkar': 'Adhkar du matin et du soir',
      'daily_quran': 'Wird quotidien du Coran',
      'daily_hadith': 'Hadith quotidien',
      'salawat_reminders': 'Rappels de Salawat',
      'activate_features': 'Activer les fonctionnalités sélectionnées',
      
      // Prayer times
      'fajr': 'Fajr',
      'dhuhr': 'Dhuhr',
      'asr': 'Asr',
      'maghrib': 'Maghrib',
      'isha': 'Isha',
      'sunrise': 'Lever du soleil',
      
      // Adhkar
      'morning_adhkar': 'Adhkar du matin',
      'evening_adhkar': 'Adhkar du soir',
      'after_prayer_adhkar': 'Adhkar après la prière',
      'sleep_adhkar': 'Adhkar du sommeil',
      
      // Notifications
      'prayer_notification_title': 'Heure de prière',
      'prayer_notification_body': 'C\'est l\'heure de la prière {{prayer}}',
      'adhkar_notification_title': 'Rappel d\'Adhkar',
      'adhkar_notification_body': 'C\'est l\'heure des adhkar {{type}}',
      'quran_notification_title': 'Wird du Coran',
      'quran_notification_body': 'Avez-vous lu votre portion quotidienne du Coran ?',
      'hadith_notification_title': 'Hadith du jour',
      
      // General
      'settings': 'Paramètres',
      'language': 'Langue',
      'about': 'À propos',
      'cancel': 'Annuler',
      'save': 'Enregistrer',
      'done': 'Terminé',
    },
  };

  String translate(String key, {Map<String, String>? params}) {
    String text = _localizedValues[languageCode]?[key] ?? _localizedValues['en']?[key] ?? key;
    
    // Replace parameters
    if (params != null) {
      params.forEach((paramKey, paramValue) {
        text = text.replaceAll('{{$paramKey}}', paramValue);
      });
    }
    
    return text;
  }

  String get onboardingTitle => translate('onboarding_title');
  String get onboardingMessage => translate('onboarding_message');
  String get yesInterested => translate('yes_interested');
  String get remindLater => translate('remind_later');
  String get notInterested => translate('not_interested');
  
  String get chooseFeatures => translate('choose_features');
  String get prayerTimes => translate('prayer_times');
  String get morningEveningAdhkar => translate('morning_evening_adhkar');
  String get dailyQuran => translate('daily_quran');
  String get dailyHadith => translate('daily_hadith');
  String get salawatReminders => translate('salawat_reminders');
  String get activateFeatures => translate('activate_features');
  
  String get fajr => translate('fajr');
  String get dhuhr => translate('dhuhr');
  String get asr => translate('asr');
  String get maghrib => translate('maghrib');
  String get isha => translate('isha');
  String get sunrise => translate('sunrise');
  
  String get morningAdhkar => translate('morning_adhkar');
  String get eveningAdhkar => translate('evening_adhkar');
  String get afterPrayerAdhkar => translate('after_prayer_adhkar');
  String get sleepAdhkar => translate('sleep_adhkar');
  
  String get settings => translate('settings');
  String get language => translate('language');
  String get about => translate('about');
  String get cancel => translate('cancel');
  String get save => translate('save');
  String get done => translate('done');
}
