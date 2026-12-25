import 'package:material_ui/material_ui.dart';

class LessonSection {
  final String heading;
  final String teacherText;
  final List<String> examples;
  final String? badgeEmoji;

  const LessonSection({
    required this.heading,
    required this.teacherText,
    this.examples = const [],
    this.badgeEmoji,
  });
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class MatchPair {
  final String left;
  final String right;

  const MatchPair({required this.left, required this.right});
}

class WordBuilderItem {
  final String id;
  final String targetWord;
  final List<String> letterChunks;
  final String hint;
  final String emoji;

  const WordBuilderItem({
    required this.id,
    required this.targetWord,
    required this.letterChunks,
    required this.hint,
    required this.emoji,
  });
}

class FlashCardItem {
  final String id;
  final int gradeNumber;
  final String front;
  final String back;
  final String category;
  final String emoji;

  const FlashCardItem({
    required this.id,
    required this.gradeNumber,
    required this.front,
    required this.back,
    required this.category,
    required this.emoji,
  });
}

class UrduLesson {
  final String id;
  final String title;
  final String subtitle;
  final String emoji;
  final int xpReward;
  final String teacherTip;
  final List<LessonSection> sections;

  const UrduLesson({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.xpReward,
    required this.teacherTip,
    required this.sections,
  });
}

class GradeLevel {
  final int number;
  final String urduNumber;
  final String title;
  final String englishTitle;
  final String ageGroup;
  final String themeSummary;
  final String teacherWelcome;
  final String emoji;
  final Color primaryColor;
  final Color lightColor;
  final List<UrduLesson> lessons;
  final List<QuizQuestion> quiz;
  final String matchGameTitle;
  final List<MatchPair> matchPairs;
  final List<WordBuilderItem> wordBuilders;
  final List<FlashCardItem> flashcards;

  const GradeLevel({
    required this.number,
    required this.urduNumber,
    required this.title,
    required this.englishTitle,
    required this.ageGroup,
    required this.themeSummary,
    required this.teacherWelcome,
    required this.emoji,
    required this.primaryColor,
    required this.lightColor,
    required this.lessons,
    required this.quiz,
    required this.matchGameTitle,
    required this.matchPairs,
    required this.wordBuilders,
    required this.flashcards,
  });

  /// Total trackable activities for this grade (lessons + quiz + match + builder).
  int get totalActivities => lessons.length + 3;
}

class BadgeInfo {
  final String id;
  final String title;
  final String description;
  final String emoji;
  final Color color;
  final int requiredStars;

  const BadgeInfo({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    required this.color,
    required this.requiredStars,
  });
}

const List<BadgeInfo> kBadges = [
  BadgeInfo(
    id: 'starter',
    title: 'پہلا قدم',
    description: 'پہلا ستارہ حاصل کیا',
    emoji: '🌱',
    color: Color(0xFF16A34A),
    requiredStars: 1,
  ),
  BadgeInfo(
    id: 'reader',
    title: 'ننھا قاری',
    description: '۵ ستارے اکٹھے کیے',
    emoji: '📖',
    color: Color(0xFF0284C7),
    requiredStars: 5,
  ),
  BadgeInfo(
    id: 'writer',
    title: 'حروف کا دوست',
    description: '۱۲ ستارے اکٹھے کیے',
    emoji: '✒️',
    color: Color(0xFF7C3AED),
    requiredStars: 12,
  ),
  BadgeInfo(
    id: 'grammar',
    title: 'گرامر ماہر',
    description: '۲۲ ستارے اکٹھے کیے',
    emoji: '🏅',
    color: Color(0xFFEA580C),
    requiredStars: 22,
  ),
  BadgeInfo(
    id: 'champion',
    title: 'اردو اُستاد کا ستارہ',
    description: '۳۵ یا زیادہ ستارے حاصل کیے',
    emoji: '👑',
    color: Color(0xFFF59E0B),
    requiredStars: 35,
  ),
];

const List<String> kUrduPraise = [
  'شاباش! بہت خوب!',
  'زبردست! آپ نے درست جواب دیا!',
  'واہ! کمال کر دیا!',
  'آفرین! ایسے ہی محنت کرتے رہیں!',
  'لاجواب! استاد جی خوش ہوئے!',
];

const List<String> kUrduEncourage = [
  'کوئی بات نہیں، دوبارہ کوشش کریں!',
  'قریب پہنچ گئے! ایک نظر پھر ڈالیں۔',
  'سیکھنے والے کبھی ہار نہیں مانتے، پھر آزمائیں!',
];

String toUrduDigits(int value) {
  const digits = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
  return value
      .toString()
      .split('')
      .map((ch) {
        final code = ch.codeUnitAt(0) - 48;
        if (code >= 0 && code <= 9) return digits[code];
        return ch;
      })
      .join();
}
