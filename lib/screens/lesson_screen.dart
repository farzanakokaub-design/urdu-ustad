import 'package:material_ui/material_ui.dart';
import '../models/curriculum_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/urdu_widgets.dart';

class LessonScreen extends StatefulWidget {
  final GradeLevel grade;
  final UrduLesson lesson;
  final AppState appState;

  const LessonScreen({
    super.key,
    required this.grade,
    required this.lesson,
    required this.appState,
  });

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  bool _saving = false;

  Future<void> _completeLesson() async {
    if (_saving) return;
    setState(() => _saving = true);
    await widget.appState.markLessonComplete(widget.lesson);
    if (!mounted) return;
    await showCelebrationDialog(
      context,
      title: 'شاباش! سبق مکمل ہوا',
      message: 'آپ نے "${widget.lesson.title}" کامیابی سے پڑھ لیا۔',
      starsEarned: 1,
      accentColor: widget.grade.primaryColor,
      buttonText: 'جماعت پر واپس جائیں',
    );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final alreadyDone =
        widget.appState.completedLessons.contains(widget.lesson.id);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('${widget.lesson.emoji} ${widget.lesson.title}')),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: widget.grade.lightColor,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: widget.grade.primaryColor.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  Text(widget.lesson.emoji, style: const TextStyle(fontSize: 38)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.lesson.title,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(color: widget.grade.primaryColor),
                        ),
                        Text(
                          widget.lesson.subtitle,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Lesson Sections
            ...widget.lesson.sections.map((section) {
              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: AppColors.softBorder, width: 1.2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (section.badgeEmoji != null) ...[
                          Text(
                            section.badgeEmoji!,
                            style: const TextStyle(fontSize: 24),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Expanded(
                          child: Text(
                            section.heading,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(color: widget.grade.primaryColor),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      section.teacherText,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    if (section.examples.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 10,
                        children: section.examples.map((ex) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: widget.grade.lightColor.withValues(
                                alpha: 0.72,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: widget.grade.primaryColor.withValues(
                                  alpha: 0.25,
                                ),
                              ),
                            ),
                            child: Text(
                              ex,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: AppColors.ink,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                ),
              );
            }),

            // Teacher Tip Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.saffronLight,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.saffron.withValues(alpha: 0.55),
                  width: 1.5,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('💡', style: TextStyle(fontSize: 28)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'استاد جی کی خاص بات',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(color: const Color(0xFF92400E)),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.lesson.teacherTip,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: const Color(0xFF78350F),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: alreadyDone
                      ? AppColors.leaf
                      : widget.grade.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: _completeLesson,
                icon: Icon(alreadyDone ? Icons.replay : Icons.star_rounded),
                label: Text(
                  alreadyDone
                      ? 'دوبارہ مکمل کریں (+۵ پوائنٹس)'
                      : 'سبق سمجھ آ گیا! ستارہ لیں ⭐',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
