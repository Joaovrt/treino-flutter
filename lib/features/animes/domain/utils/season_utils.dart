import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';

class SeasonUtils {
  static int getCurrentYear() {
    return DateTime.now().year;
  }

  static Season getCurrentSeason() {
    final month = DateTime.now().month;
    if (month >= 3 && month <= 5) return Season.spring;
    if (month >= 6 && month <= 8) return Season.summer;
    if (month >= 9 && month <= 11) return Season.fall;
    return Season.winter;
  }
}