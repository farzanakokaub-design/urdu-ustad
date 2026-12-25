import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/curriculum_models.dart';
import '../theme/app_theme.dart';

class AppState extends ChangeNotifier {
  static const _kStudentName = 'student_name';
  static const _kFont = 'urdu_font';
  static const _kTextScale = 'text_scale';
  static const _kCompletedLessons = 'completed_lessons';
  static const _kCompletedActivities = 'completed_activities';
  static const _kMasteredCards = 'mastered_cards';
  static const _kStars = 'stars';
  static const _kXp = 'xp';
  static const _kStreak = 'streak';
  static const _kLastActiveDay = 'last_active_day';

  SharedPreferences? _prefs;

  String studentName = 'ننھے دوست';
  UrduFontChoice fontChoice = UrduFontChoice.mehr;
  double textScale = 1.05;
  int stars = 0;
  int xp = 0;
  int streak = 1;
  Set<String> completedLessons = {};
  Set<String> completedActivities = {};
  Set<String> masteredCards = {};

  bool get isLoaded => _prefs != null;

  Future<void> init({SharedPreferences? mockPrefs}) async {
    try {
      _prefs = mockPrefs ?? await SharedPreferences.getInstance();
    } catch (_) {
      // Safe fallback in headless tests without platform channels.
      return;
    }
    studentName = _prefs!.getString(_kStudentName) ?? 'ننھے دوست';
    final savedFont = _prefs!.getString(_kFont);
    fontChoice = savedFont == UrduFontChoice.noto.name
        ? UrduFontChoice.noto
        : UrduFontChoice.mehr;
    textScale = (_prefs!.getDouble(_kTextScale) ?? 1.05).clamp(0.9, 1.35);
    stars = _prefs!.getInt(_kStars) ?? 0;
    xp = _prefs!.getInt(_kXp) ?? 0;
    streak = _prefs!.getInt(_kStreak) ?? 1;
    completedLessons =
        (_prefs!.getStringList(_kCompletedLessons) ?? []).toSet();
    completedActivities =
        (_prefs!.getStringList(_kCompletedActivities) ?? []).toSet();
    masteredCards = (_prefs!.getStringList(_kMasteredCards) ?? []).toSet();
    _updateStreakForToday();
    notifyListeners();
  }

  void _updateStreakForToday() {
    final today = DateTime.now();
    final todayKey = '${today.year}-${today.month}-${today.day}';
    final lastKey = _prefs?.getString(_kLastActiveDay);
    if (lastKey == null) {
      streak = 1;
      _prefs?.setString(_kLastActiveDay, todayKey);
      _prefs?.setInt(_kStreak, streak);
    } else if (lastKey != todayKey) {
      final yesterday = today.subtract(const Duration(days: 1));
      final yKey = '${yesterday.year}-${yesterday.month}-${yesterday.day}';
      streak = (lastKey == yKey) ? streak + 1 : 1;
      _prefs?.setString(_kLastActiveDay, todayKey);
      _prefs?.setInt(_kStreak, streak);
    }
  }

  String get rankTitle {
    if (stars >= 35) return 'اردو اُستاد کا ستارہ';
    if (stars >= 22) return 'گرامر ماہر';
    if (stars >= 12) return 'حروف کا دوست';
    if (stars >= 5) return 'ننھا قاری';
    return 'نیا طالب علم';
  }

  int completedCountForGrade(GradeLevel grade) {
    var count = 0;
    for (final lesson in grade.lessons) {
      if (completedLessons.contains(lesson.id)) count++;
    }
    if (completedActivities.contains('quiz_${grade.number}')) count++;
    if (completedActivities.contains('match_${grade.number}')) count++;
    if (completedActivities.contains('builder_${grade.number}')) count++;
    return count;
  }

  double progressForGrade(GradeLevel grade) {
    if (grade.totalActivities == 0) return 0;
    return completedCountForGrade(grade) / grade.totalActivities;
  }

  bool isActivityDone(String key) => completedActivities.contains(key);

  Future<void> markLessonComplete(UrduLesson lesson) async {
    final isFirst = completedLessons.add(lesson.id);
    if (isFirst) {
      stars += 1;
      xp += lesson.xpReward;
    } else {
      xp += 5;
    }
    await _save();
    notifyListeners();
  }

  Future<void> markActivityComplete(
    String key, {
    required int bonusStars,
    required int bonusXp,
  }) async {
    final isFirst = completedActivities.add(key);
    if (isFirst) {
      stars += bonusStars;
      xp += bonusXp;
    } else {
      xp += 10;
    }
    await _save();
    notifyListeners();
  }

  Future<void> toggleMasteredCard(String cardId) async {
    if (masteredCards.contains(cardId)) {
      masteredCards.remove(cardId);
    } else {
      masteredCards.add(cardId);
      xp += 5;
    }
    await _save();
    notifyListeners();
  }

  Future<void> setFontChoice(UrduFontChoice choice) async {
    if (fontChoice == choice) return;
    fontChoice = choice;
    await _prefs?.setString(_kFont, choice.name);
    notifyListeners();
  }

  Future<void> setTextScale(double value) async {
    textScale = value.clamp(0.9, 1.35);
    await _prefs?.setDouble(_kTextScale, textScale);
    notifyListeners();
  }

  Future<void> setStudentName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    studentName = trimmed;
    await _prefs?.setString(_kStudentName, trimmed);
    notifyListeners();
  }

  Future<void> resetProgress() async {
    stars = 0;
    xp = 0;
    streak = 1;
    completedLessons.clear();
    completedActivities.clear();
    masteredCards.clear();
    await _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = _prefs;
    if (prefs == null) return;
    await prefs.setInt(_kStars, stars);
    await prefs.setInt(_kXp, xp);
    await prefs.setInt(_kStreak, streak);
    await prefs.setStringList(_kCompletedLessons, completedLessons.toList());
    await prefs.setStringList(
      _kCompletedActivities,
      completedActivities.toList(),
    );
    await prefs.setStringList(_kMasteredCards, masteredCards.toList());
  }
}
