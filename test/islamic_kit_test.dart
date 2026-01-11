import 'package:flutter_test/flutter_test.dart';
import 'package:islamic_kit/islamic_kit.dart';

void main() {
  group('Islamic Kit Tests', () {
    test('IslamicKitConfig creation', () {
      const config = IslamicKitConfig(
        defaultLanguage: 'ar',
        enablePrayerReminders: true,
        enableAdhkarReminders: true,
      );

      expect(config.defaultLanguage, 'ar');
      expect(config.enablePrayerReminders, true);
      expect(config.enableAdhkarReminders, true);
    });

    test('IslamicKitConfig copyWith', () {
      const config = IslamicKitConfig();
      final newConfig = config.copyWith(defaultLanguage: 'fr');

      expect(newConfig.defaultLanguage, 'fr');
      expect(newConfig.enablePrayerReminders, true);
    });

    test('Quran Service - Daily Wird', () {
      final wird = QuranService.getDailyWird(DateTime(2026, 1, 1));
      expect(wird.juzNumber, 1);
      
      final wird2 = QuranService.getDailyWird(DateTime(2026, 1, 15));
      expect(wird2.juzNumber, 15);
    });

    test('Hadith Service - Daily Hadith', () {
      final hadith = HadithService.getDailyHadith(DateTime.now());
      expect(hadith.textArabic, isNotEmpty);
      expect(hadith.translationEnglish, isNotEmpty);
      expect(hadith.translationFrench, isNotEmpty);
    });

    test('Adhkar Service - Get Adhkar by Type', () {
      final morningAdhkar = AdhkarService.getAdhkar(AdhkarType.morning);
      expect(morningAdhkar, isNotNull);
      expect(morningAdhkar!.items, isNotEmpty);

      final eveningAdhkar = AdhkarService.getAdhkar(AdhkarType.evening);
      expect(eveningAdhkar, isNotNull);
      expect(eveningAdhkar!.items, isNotEmpty);
    });

    test('Adhkar Service - Random Adhkar', () {
      final randomAdhkar = AdhkarService.getRandomAdhkar();
      expect(randomAdhkar, isNotNull);
      expect(randomAdhkar!.textArabic, isNotEmpty);
    });

    test('AppLocalizations - English', () {
      final l10n = AppLocalizations('en');
      expect(l10n.onboardingTitle, 'Islamic Content');
      expect(l10n.yesInterested, 'Yes, I\'m interested');
    });

    test('AppLocalizations - Arabic', () {
      final l10n = AppLocalizations('ar');
      expect(l10n.onboardingTitle, 'المحتوى الإسلامي');
      expect(l10n.yesInterested, 'نعم، أنا مهتم');
    });

    test('AppLocalizations - French', () {
      final l10n = AppLocalizations('fr');
      expect(l10n.onboardingTitle, 'Contenu Islamique');
      expect(l10n.yesInterested, 'Oui, je suis intéressé');
    });

    test('Prayer Calculation Methods', () {
      expect(PrayerCalculationParameters.muslimWorldLeague.fajrAngle, 18.0);
      expect(PrayerCalculationParameters.ummAlQura.fajrAngle, 18.5);
      expect(PrayerCalculationParameters.egyptian.fajrAngle, 19.5);
      expect(PrayerCalculationParameters.isna.fajrAngle, 15.0);
    });
  });
}
