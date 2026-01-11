/// Quran Data Model
class QuranData {
  final List<Surah> surahs;

  const QuranData({required this.surahs});

  /// Get surah by number (1-114)
  Surah? getSurah(int number) {
    if (number < 1 || number > 114) return null;
    return surahs.firstWhere((s) => s.number == number);
  }

  /// Search in Quran
  List<SearchResult> search(String query, {String language = 'ar'}) {
    final results = <SearchResult>[];
    
    for (final surah in surahs) {
      for (final ayah in surah.ayahs) {
        final text = language == 'ar' ? ayah.textArabic : ayah.textTranslation;
        if (text.toLowerCase().contains(query.toLowerCase())) {
          results.add(SearchResult(
            surah: surah,
            ayah: ayah,
            matchedText: text,
          ));
        }
      }
    }
    
    return results;
  }
}

/// Surah (Chapter) Model
class Surah {
  final int number;
  final String nameArabic;
  final String nameEnglish;
  final String nameFrench;
  final String revelationType; // 'Meccan' or 'Medinan'
  final int numberOfAyahs;
  final List<Ayah> ayahs;

  const Surah({
    required this.number,
    required this.nameArabic,
    required this.nameEnglish,
    required this.nameFrench,
    required this.revelationType,
    required this.numberOfAyahs,
    required this.ayahs,
  });

  String getName(String language) {
    switch (language) {
      case 'ar':
        return nameArabic;
      case 'fr':
        return nameFrench;
      default:
        return nameEnglish;
    }
  }
}

/// Ayah (Verse) Model
class Ayah {
  final int number;
  final int numberInSurah;
  final String textArabic;
  final String textTranslation;
  final int juz;
  final int page;

  const Ayah({
    required this.number,
    required this.numberInSurah,
    required this.textArabic,
    required this.textTranslation,
    required this.juz,
    required this.page,
  });
}

/// Search Result Model
class SearchResult {
  final Surah surah;
  final Ayah ayah;
  final String matchedText;

  const SearchResult({
    required this.surah,
    required this.ayah,
    required this.matchedText,
  });
}

/// Quran Service
class QuranService {
  static QuranData? _quranData;

  /// Initialize Quran data (should load from assets)
  static Future<void> initialize() async {
    // TODO: Load actual Quran data from JSON assets
    // For now, returning sample data
    _quranData = const QuranData(surahs: []);
  }

  /// Get Quran data
  static QuranData? get quranData => _quranData;

  /// Get daily wird (suggested reading)
  static DailyWird getDailyWird(DateTime date) {
    // Calculate which juz to read based on day of month
    final dayOfMonth = date.day;
    final juzNumber = ((dayOfMonth - 1) % 30) + 1;
    
    return DailyWird(
      date: date,
      juzNumber: juzNumber,
      recommendation: 'Read Juz $juzNumber today',
    );
  }
}

/// Daily Wird Model
class DailyWird {
  final DateTime date;
  final int juzNumber;
  final String recommendation;

  const DailyWird({
    required this.date,
    required this.juzNumber,
    required this.recommendation,
  });
}
