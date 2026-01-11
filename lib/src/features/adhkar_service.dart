/// Adhkar (Remembrances) Model
class Adhkar {
  final String id;
  final AdhkarType type;
  final List<AdhkarItem> items;

  const Adhkar({
    required this.id,
    required this.type,
    required this.items,
  });
}

/// Adhkar Type
enum AdhkarType {
  morning,
  evening,
  afterPrayer,
  sleep,
  general,
}

/// Individual Adhkar Item
class AdhkarItem {
  final String textArabic;
  final String textTransliteration;
  final String translationEnglish;
  final String translationFrench;
  final int count;
  final String? reference;
  final String? benefit;

  const AdhkarItem({
    required this.textArabic,
    required this.textTransliteration,
    required this.translationEnglish,
    required this.translationFrench,
    this.count = 1,
    this.reference,
    this.benefit,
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

/// Adhkar Service
class AdhkarService {
  static final Map<AdhkarType, Adhkar> _adhkarData = {
    AdhkarType.morning: Adhkar(
      id: 'morning',
      type: AdhkarType.morning,
      items: [
        const AdhkarItem(
          textArabic: 'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ',
          textTransliteration: 'Asbahna wa asbahal-mulku lillah, walhamdu lillah',
          translationEnglish: 'We have entered a new day and with it all dominion is Allah\'s, and all praise is for Allah',
          translationFrench: 'Nous sommes entrés dans un nouveau jour et avec lui toute domination appartient à Allah, et toutes les louanges sont pour Allah',
          count: 1,
          reference: 'Muslim',
        ),
        const AdhkarItem(
          textArabic: 'اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ النُّشُورُ',
          textTransliteration: 'Allahumma bika asbahna, wa bika amsayna, wa bika nahya, wa bika namutu, wa ilaykan-nushur',
          translationEnglish: 'O Allah, by You we have reached the morning, and by You we reach the evening, by You we live and by You we die, and to You is the resurrection',
          translationFrench: 'Ô Allah, par Toi nous avons atteint le matin, et par Toi nous atteignons le soir, par Toi nous vivons et par Toi nous mourons, et vers Toi est la résurrection',
          count: 1,
          reference: 'Tirmidhi',
        ),
        const AdhkarItem(
          textArabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
          textTransliteration: 'Subhanallahi wa bihamdihi',
          translationEnglish: 'Glory is to Allah and praise is to Him',
          translationFrench: 'Gloire à Allah et louange à Lui',
          count: 100,
          reference: 'Muslim',
        ),
      ],
    ),
    AdhkarType.evening: Adhkar(
      id: 'evening',
      type: AdhkarType.evening,
      items: [
        const AdhkarItem(
          textArabic: 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ',
          textTransliteration: 'Amsayna wa amsal-mulku lillah, walhamdu lillah',
          translationEnglish: 'We have entered the evening and with it all dominion is Allah\'s, and all praise is for Allah',
          translationFrench: 'Nous sommes entrés dans la soirée et avec elle toute domination appartient à Allah, et toutes les louanges sont pour Allah',
          count: 1,
          reference: 'Muslim',
        ),
        const AdhkarItem(
          textArabic: 'اللَّهُمَّ بِكَ أَمْسَيْنَا، وَبِكَ أَصْبَحْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ الْمَصِيرُ',
          textTransliteration: 'Allahumma bika amsayna, wa bika asbahna, wa bika nahya, wa bika namutu, wa ilaykal-masir',
          translationEnglish: 'O Allah, by You we have reached the evening, and by You we reach the morning, by You we live and by You we die, and to You is the return',
          translationFrench: 'Ô Allah, par Toi nous avons atteint le soir, et par Toi nous atteignons le matin, par Toi nous vivons et par Toi nous mourons, et vers Toi est le retour',
          count: 1,
          reference: 'Tirmidhi',
        ),
      ],
    ),
    AdhkarType.afterPrayer: Adhkar(
      id: 'after_prayer',
      type: AdhkarType.afterPrayer,
      items: [
        const AdhkarItem(
          textArabic: 'أَسْتَغْفِرُ اللَّهَ',
          textTransliteration: 'Astaghfirullah',
          translationEnglish: 'I seek forgiveness from Allah',
          translationFrench: 'Je demande pardon à Allah',
          count: 3,
          reference: 'Muslim',
        ),
        const AdhkarItem(
          textArabic: 'اللَّهُمَّ أَنْتَ السَّلَامُ، وَمِنْكَ السَّلَامُ، تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
          textTransliteration: 'Allahumma antas-salam, wa minkas-salam, tabarakta ya dhal-jalali wal-ikram',
          translationEnglish: 'O Allah, You are Peace, and from You comes peace. Blessed are You, O Possessor of majesty and honor',
          translationFrench: 'Ô Allah, Tu es la Paix, et de Toi vient la paix. Béni sois-Tu, Ô Possesseur de majesté et d\'honneur',
          count: 1,
          reference: 'Muslim',
        ),
        const AdhkarItem(
          textArabic: 'سُبْحَانَ اللَّهِ',
          textTransliteration: 'Subhanallah',
          translationEnglish: 'Glory is to Allah',
          translationFrench: 'Gloire à Allah',
          count: 33,
          reference: 'Bukhari & Muslim',
        ),
        const AdhkarItem(
          textArabic: 'الْحَمْدُ لِلَّهِ',
          textTransliteration: 'Alhamdulillah',
          translationEnglish: 'All praise is for Allah',
          translationFrench: 'Toutes les louanges sont pour Allah',
          count: 33,
          reference: 'Bukhari & Muslim',
        ),
        const AdhkarItem(
          textArabic: 'اللَّهُ أَكْبَرُ',
          textTransliteration: 'Allahu Akbar',
          translationEnglish: 'Allah is the Greatest',
          translationFrench: 'Allah est le Plus Grand',
          count: 34,
          reference: 'Bukhari & Muslim',
        ),
      ],
    ),
    AdhkarType.sleep: Adhkar(
      id: 'sleep',
      type: AdhkarType.sleep,
      items: [
        const AdhkarItem(
          textArabic: 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا',
          textTransliteration: 'Bismika Allahumma amutu wa ahya',
          translationEnglish: 'In Your name, O Allah, I die and I live',
          translationFrench: 'En Ton nom, Ô Allah, je meurs et je vis',
          count: 1,
          reference: 'Bukhari',
        ),
        const AdhkarItem(
          textArabic: 'آية الكرسي',
          textTransliteration: 'Ayat al-Kursi',
          translationEnglish: 'The Throne Verse (2:255)',
          translationFrench: 'Le Verset du Trône (2:255)',
          count: 1,
          reference: 'Bukhari',
          benefit: 'Protection throughout the night',
        ),
      ],
    ),
  };

  /// Get adhkar by type
  static Adhkar? getAdhkar(AdhkarType type) {
    return _adhkarData[type];
  }

  /// Get all adhkar
  static Map<AdhkarType, Adhkar> getAllAdhkar() {
    return _adhkarData;
  }

  /// Get random adhkar item
  static AdhkarItem? getRandomAdhkar() {
    final allItems = <AdhkarItem>[];
    _adhkarData.values.forEach((adhkar) {
      allItems.addAll(adhkar.items);
    });
    
    if (allItems.isEmpty) return null;
    
    final random = DateTime.now().millisecondsSinceEpoch % allItems.length;
    return allItems[random];
  }
}
