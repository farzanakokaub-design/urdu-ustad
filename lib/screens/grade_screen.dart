import 'package:material_ui/material_ui.dart';
import '../models/curriculum_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/urdu_widgets.dart';
import 'flashcards_screen.dart';
import 'lesson_screen.dart';
import 'match_game_screen.dart';
import 'quiz_screen.dart';
import 'word_builder_screen.dart';

class GradeScreen extends StatelessWidget {
  final GradeLevel grade;
  final AppState appState;

  const GradeScreen({
    super.key,
    required this.grade,
    required this.appState,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final pct = (appState.progressForGrade(grade) * 100).round();
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            appBar: AppBar(
              title: Text('${grade.emoji} ${grade.title}'),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(left: 14),
                  child: Center(
                    child: StatPill(
                      emoji: '⭐',
                      value: '${toUrduDigits(pct)}٪',
                      background: grade.lightColor,
                      foreground: grade.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              children: [
                UstadBanner(
                  title: '${grade.title} (${grade.ageGroup})',
                  message: grade.teacherWelcome,
                  color: grade.primaryColor,
                ),
                const SizedBox(height: 20),

                // Lessons Section
                Text(
                  '📚 استاد جی کے اسباق',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                ...grade.lessons.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final lesson = entry.value;
                  final done = appState.completedLessons.contains(lesson.id);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Material(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(20),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => LessonScreen(
                                grade: grade,
                                lesson: lesson,
                                appState: appState,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: done
                                  ? AppColors.leaf
                                  : grade.primaryColor.withValues(alpha: 0.25),
                              width: done ? 2 : 1.2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(
                                  color: done
                                      ? AppColors.leafLight
                                      : grade.lightColor,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  lesson.emoji,
                                  style: const TextStyle(fontSize: 26),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'سبق ${toUrduDigits(idx + 1)}: ${lesson.title}',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                    Text(
                                      lesson.subtitle,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: done
                                      ? AppColors.leaf
                                      : grade.lightColor,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  done ? 'مکمل ✓' : 'پڑھیں',
                                  style: TextStyle(
                                    color: done
                                        ? Colors.white
                                        : grade.primaryColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 18),

                // Colorful Interactive Activities Grid
                Text(
                  '🎮 رنگین اور دلچسپ سرگرمیاں',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.12,
                  children: [
                    ActivityActionTile(
                      emoji: '🧠',
                      title: 'ذہانت کا کوئز',
                      subtitle:
                          '${toUrduDigits(grade.quiz.length)} دلچسپ سوالات',
                      color: AppColors.plum,
                      lightColor: AppColors.plumLight,
                      completed: appState.isActivityDone('quiz_${grade.number}'),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => QuizScreen(
                            grade: grade,
                            appState: appState,
                          ),
                        ),
                      ),
                    ),
                    ActivityActionTile(
                      emoji: '🧩',
                      title: 'جوڑیں ملائیں',
                      subtitle: grade.matchGameTitle,
                      color: AppColors.sky,
                      lightColor: AppColors.skyLight,
                      completed:
                          appState.isActivityDone('match_${grade.number}'),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => MatchGameScreen(
                            grade: grade,
                            appState: appState,
                          ),
                        ),
                      ),
                    ),
                    ActivityActionTile(
                      emoji: '🔤',
                      title: 'الفاظ بنائیں',
                      subtitle: 'حروف جوڑ کر لفظ تیار کریں',
                      color: AppColors.mango,
                      lightColor: AppColors.mangoLight,
                      completed:
                          appState.isActivityDone('builder_${grade.number}'),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => WordBuilderScreen(
                            grade: grade,
                            appState: appState,
                          ),
                        ),
                      ),
                    ),
                    ActivityActionTile(
                      emoji: '🃏',
                      title: 'فلیش کارڈز',
                      subtitle: 'الٹ پلٹ کر یاد کریں',
                      color: AppColors.berry,
                      lightColor: AppColors.berryLight,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => Directionality(
                            textDirection: TextDirection.rtl,
                            child: Scaffold(
                              appBar: AppBar(
                                title: Text('🃏 ${grade.title} فلیش کارڈز'),
                              ),
                              body: FlashcardsScreen(
                                appState: appState,
                                initialGrade: grade.number,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
