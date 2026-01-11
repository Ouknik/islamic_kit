import 'dart:math' as math;

/// Prayer Times Calculator
class PrayerTimesCalculator {
  static const double _radiansToDegrees = 180.0 / math.pi;
  static const double _degreesToRadians = math.pi / 180.0;

  /// Calculate prayer times for a given date and location
  static Map<String, DateTime> calculatePrayerTimes({
    required DateTime date,
    required double latitude,
    required double longitude,
    required double timezone,
    required PrayerCalculationParameters parameters,
  }) {
    // Calculate Julian date
    final julianDate = _calculateJulianDate(date);
    
    // Calculate sun declination
    final sunDeclination = _calculateSunDeclination(julianDate);
    
    // Calculate equation of time
    final equationOfTime = _calculateEquationOfTime(julianDate);
    
    // Calculate prayer times
    final times = <String, DateTime>{};
    
    // Fajr
    times['fajr'] = _calculatePrayerTime(
      date: date,
      latitude: latitude,
      longitude: longitude,
      timezone: timezone,
      sunDeclination: sunDeclination,
      equationOfTime: equationOfTime,
      angle: parameters.fajrAngle,
      isSunrise: false,
    );
    
    // Sunrise
    times['sunrise'] = _calculatePrayerTime(
      date: date,
      latitude: latitude,
      longitude: longitude,
      timezone: timezone,
      sunDeclination: sunDeclination,
      equationOfTime: equationOfTime,
      angle: 0.833,
      isSunrise: true,
    );
    
    // Dhuhr
    times['dhuhr'] = _calculateDhuhr(
      date: date,
      longitude: longitude,
      timezone: timezone,
      equationOfTime: equationOfTime,
    );
    
    // Asr
    times['asr'] = _calculateAsr(
      date: date,
      latitude: latitude,
      longitude: longitude,
      timezone: timezone,
      sunDeclination: sunDeclination,
      equationOfTime: equationOfTime,
      asrFactor: parameters.asrFactor,
    );
    
    // Maghrib
    times['maghrib'] = _calculatePrayerTime(
      date: date,
      latitude: latitude,
      longitude: longitude,
      timezone: timezone,
      sunDeclination: sunDeclination,
      equationOfTime: equationOfTime,
      angle: 0.833,
      isSunrise: false,
    );
    
    // Isha
    times['isha'] = _calculatePrayerTime(
      date: date,
      latitude: latitude,
      longitude: longitude,
      timezone: timezone,
      sunDeclination: sunDeclination,
      equationOfTime: equationOfTime,
      angle: parameters.ishaAngle,
      isSunrise: false,
    );
    
    return times;
  }

  static double _calculateJulianDate(DateTime date) {
    final year = date.year;
    final month = date.month;
    final day = date.day;
    
    if (month <= 2) {
      return 367 * year - (7 * (year + ((month + 9) / 12).floor()) / 4).floor() +
          (275 * month / 9).floor() + day + 1721013.5;
    } else {
      return 367 * year - (7 * (year + ((month + 9) / 12).floor()) / 4).floor() +
          (275 * month / 9).floor() + day + 1721013.5;
    }
  }

  static double _calculateSunDeclination(double julianDate) {
    final d = julianDate - 2451545.0;
    final g = 357.529 + 0.98560028 * d;
    final q = 280.459 + 0.98564736 * d;
    final l = q + 1.915 * math.sin(g * _degreesToRadians) +
        0.020 * math.sin(2 * g * _degreesToRadians);
    
    final e = 23.439 - 0.00000036 * d;
    final ra = math.atan2(
      math.cos(e * _degreesToRadians) * math.sin(l * _degreesToRadians),
      math.cos(l * _degreesToRadians),
    ) * _radiansToDegrees;
    
    return math.asin(
      math.sin(e * _degreesToRadians) * math.sin(l * _degreesToRadians),
    ) * _radiansToDegrees;
  }

  static double _calculateEquationOfTime(double julianDate) {
    final d = julianDate - 2451545.0;
    final g = 357.529 + 0.98560028 * d;
    final q = 280.459 + 0.98564736 * d;
    final l = q + 1.915 * math.sin(g * _degreesToRadians) +
        0.020 * math.sin(2 * g * _degreesToRadians);
    
    final e = 23.439 - 0.00000036 * d;
    final ra = math.atan2(
      math.cos(e * _degreesToRadians) * math.sin(l * _degreesToRadians),
      math.cos(l * _degreesToRadians),
    ) * _radiansToDegrees;
    
    return q - ra;
  }

  static DateTime _calculatePrayerTime({
    required DateTime date,
    required double latitude,
    required double longitude,
    required double timezone,
    required double sunDeclination,
    required double equationOfTime,
    required double angle,
    required bool isSunrise,
  }) {
    final hourAngle = math.acos(
      (math.cos((90 + angle) * _degreesToRadians) -
          math.sin(sunDeclination * _degreesToRadians) *
              math.sin(latitude * _degreesToRadians)) /
          (math.cos(sunDeclination * _degreesToRadians) *
              math.cos(latitude * _degreesToRadians)),
    ) * _radiansToDegrees;
    
    final time = 12 +
        (isSunrise ? -hourAngle : hourAngle) / 15.0 -
        longitude / 15.0 +
        timezone -
        equationOfTime / 60.0;
    
    final hours = time.floor();
    final minutes = ((time - hours) * 60).round();
    
    return DateTime(date.year, date.month, date.day, hours, minutes);
  }

  static DateTime _calculateDhuhr({
    required DateTime date,
    required double longitude,
    required double timezone,
    required double equationOfTime,
  }) {
    final time = 12 - longitude / 15.0 + timezone - equationOfTime / 60.0;
    final hours = time.floor();
    final minutes = ((time - hours) * 60).round();
    
    return DateTime(date.year, date.month, date.day, hours, minutes);
  }

  static DateTime _calculateAsr({
    required DateTime date,
    required double latitude,
    required double longitude,
    required double timezone,
    required double sunDeclination,
    required double equationOfTime,
    required int asrFactor,
  }) {
    final angle = -math.atan(
      1.0 / (asrFactor + math.tan((latitude - sunDeclination).abs() * _degreesToRadians)),
    ) * _radiansToDegrees;
    
    return _calculatePrayerTime(
      date: date,
      latitude: latitude,
      longitude: longitude,
      timezone: timezone,
      sunDeclination: sunDeclination,
      equationOfTime: equationOfTime,
      angle: 90 - angle,
      isSunrise: false,
    );
  }
}

/// Prayer calculation parameters
class PrayerCalculationParameters {
  final double fajrAngle;
  final double ishaAngle;
  final int asrFactor;

  const PrayerCalculationParameters({
    required this.fajrAngle,
    required this.ishaAngle,
    this.asrFactor = 1,
  });

  /// Muslim World League
  static const muslimWorldLeague = PrayerCalculationParameters(
    fajrAngle: 18.0,
    ishaAngle: 17.0,
  );

  /// Umm Al-Qura
  static const ummAlQura = PrayerCalculationParameters(
    fajrAngle: 18.5,
    ishaAngle: 90.0, // Fixed 90 minutes after Maghrib
  );

  /// Egyptian General Authority
  static const egyptian = PrayerCalculationParameters(
    fajrAngle: 19.5,
    ishaAngle: 17.5,
  );

  /// Islamic Society of North America
  static const isna = PrayerCalculationParameters(
    fajrAngle: 15.0,
    ishaAngle: 15.0,
  );

  /// University of Islamic Sciences, Karachi
  static const karachi = PrayerCalculationParameters(
    fajrAngle: 18.0,
    ishaAngle: 18.0,
  );

  /// Institute of Geophysics, University of Tehran
  static const tehran = PrayerCalculationParameters(
    fajrAngle: 17.7,
    ishaAngle: 14.0,
  );
}
