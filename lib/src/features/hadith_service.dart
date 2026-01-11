/// Hadith Model
class Hadith {
  final String id;
  final String textArabic;
  final String translationEnglish;
  final String translationFrench;
  final String narrator;
  final String reference;
  final String collection;
  final String? grade; // Sahih, Hasan, etc.

  const Hadith({
    required this.id,
    required this.textArabic,
    required this.translationEnglish,
    required this.translationFrench,
    required this.narrator,
    required this.reference,
    required this.collection,
    this.grade,
  });

  String getTranslation(String language) {
    switch (language) {
      case 'ar':
        return textArabic;
      case 'fr':
        return translationFrench;
      default:
        return translationEnglish;
    }
  }
}

/// Hadith Collection
enum HadithCollection {
  fortyNawawi,
  riyadAsSalihin,
  bukhari,
  muslim,
}

/// Hadith Service
class HadithService {
  static final List<Hadith> _fortyNawawiHadiths = [
    const Hadith(
      id: 'nawawi_1',
      textArabic: 'عَنْ أَمِيرِ الْمُؤْمِنِينَ أَبِي حَفْصٍ عُمَرَ بْنِ الْخَطَّابِ رَضِيَ اللهُ عَنْهُ قَالَ: سَمِعْتُ رَسُولَ اللَّهِ صلى الله عليه و سلم يَقُولُ: "إنَّمَا الْأَعْمَالُ بِالنِّيَّاتِ، وَإِنَّمَا لِكُلِّ امْرِئٍ مَا نَوَى"',
      translationEnglish: 'On the authority of Umar bin Al-Khattab (may Allah be pleased with him), who said: I heard the Messenger of Allah (peace be upon him) say: "Actions are but by intentions, and every man shall have only that which he intended."',
      translationFrench: 'D\'après Omar ibn Al-Khattab (qu\'Allah l\'agrée), qui a dit : J\'ai entendu le Messager d\'Allah (paix sur lui) dire : "Les actes ne valent que par les intentions, et chacun n\'aura que ce qu\'il a eu comme intention."',
      narrator: 'Umar ibn Al-Khattab',
      reference: 'Hadith 1',
      collection: 'Forty Nawawi',
      grade: 'Sahih',
    ),
    const Hadith(
      id: 'nawawi_2',
      textArabic: 'عَنْ عُمَرَ رَضِيَ اللهُ عَنْهُ أَيْضًا قَالَ: بَيْنَمَا نَحْنُ جُلُوسٌ عِنْدَ رَسُولِ اللَّهِ صلى الله عليه و سلم ذَاتَ يَوْمٍ، إذْ طَلَعَ عَلَيْنَا رَجُلٌ شَدِيدُ بَيَاضِ الثِّيَابِ، شَدِيدُ سَوَادِ الشَّعْرِ...',
      translationEnglish: 'On the authority of Umar (may Allah be pleased with him), who said: "One day while we were sitting with the Messenger of Allah (peace be upon him), there appeared before us a man whose clothes were exceedingly white..."',
      translationFrench: 'D\'après Omar (qu\'Allah l\'agrée), qui a dit : "Un jour, alors que nous étions assis auprès du Messager d\'Allah (paix sur lui), un homme apparut devant nous dont les vêtements étaient extrêmement blancs..."',
      narrator: 'Umar ibn Al-Khattab',
      reference: 'Hadith 2',
      collection: 'Forty Nawawi',
      grade: 'Sahih',
    ),
    const Hadith(
      id: 'nawawi_3',
      textArabic: 'عَنْ أَبِي عَبْدِ الرَّحْمَنِ عَبْدِ اللَّهِ بْنِ عُمَرَ بْنِ الْخَطَّابِ رَضِيَ اللَّهُ عَنْهُمَا قَالَ: سَمِعْت رَسُولَ اللَّهِ صلى الله عليه و سلم يَقُولُ: "بُنِيَ الْإِسْلَامُ عَلَى خَمْسٍ..."',
      translationEnglish: 'On the authority of Abdullah ibn Umar (may Allah be pleased with them), who said: I heard the Messenger of Allah (peace be upon him) say: "Islam is built upon five..."',
      translationFrench: 'D\'après Abdullah ibn Omar (qu\'Allah les agrée), qui a dit : J\'ai entendu le Messager d\'Allah (paix sur lui) dire : "L\'Islam est bâti sur cinq..."',
      narrator: 'Abdullah ibn Umar',
      reference: 'Hadith 3',
      collection: 'Forty Nawawi',
      grade: 'Sahih',
    ),
  ];

  /// Get daily hadith
  static Hadith getDailyHadith(DateTime date) {
    // Select hadith based on day of year
    final dayOfYear = date.difference(DateTime(date.year, 1, 1)).inDays;
    final index = dayOfYear % _fortyNawawiHadiths.length;
    return _fortyNawawiHadiths[index];
  }

  /// Get hadith by collection
  static List<Hadith> getHadithsByCollection(HadithCollection collection) {
    switch (collection) {
      case HadithCollection.fortyNawawi:
        return _fortyNawawiHadiths;
      default:
        return _fortyNawawiHadiths;
    }
  }

  /// Get random hadith
  static Hadith getRandomHadith() {
    final random = DateTime.now().millisecondsSinceEpoch % _fortyNawawiHadiths.length;
    return _fortyNawawiHadiths[random];
  }

  /// Get all hadiths
  static List<Hadith> getAllHadiths() {
    return _fortyNawawiHadiths;
  }
}
