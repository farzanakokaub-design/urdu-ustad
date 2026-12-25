import 'dart:math';
import 'package:material_ui/material_ui.dart';
import '../models/curriculum_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/urdu_widgets.dart';

class QuizScreen extends StatefulWidget {
  final GradeLevel grade;
  final AppState appState;

  const QuizScreen({super.key, required this.grade, required this.appState});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final _rng = Random();
  int _index = 0;
  int _score = 0;
  int? _selectedOption;
  bool _answered = false;
  String _feedback = '';

  QuizQuestion get _current => widget.grade.quiz[_index];

  void _selectOption(int optionIdx) {
    if (_answered) return;
    final isCorrect = optionIdx == _current.correctIndex;
    setState(() {
      _selectedOption = optionIdx;
      _answered = true;
      if (isCorrect) {
        _score++;
        _feedback = kUrduPraise[_rng.nextInt(kUrduPraise.length)];
      } else {
        _feedback = kUrduEncourage[_rng.nextInt(kUrduEncourage.length)];
      }
    });
  }

  Future<void> _next() async {
    if (_index < widget.grade.quiz.length - 1) {
      setState(() {
        _index++;
        _selectedOption = null;
        _answered = false;
        _feedback = '';
      });
    } else {
      final total = widget.grade.quiz.length;
      final stars = _score == total
          ? 3
          : (_score >= (total / 2).ceil() ? 2 : 1);
      await widget.appState.markActivityComplete(
        'quiz_${widget.grade.number}',
        bonusStars: stars,
        bonusXp: _score * 15,
      );
      if (!mounted) return;
      await showCelebrationDialog(
        context,
        title: 'کوئز مکمل ہو گیا!',
        message:
            'آپ نے ${toUrduDigits(total)} میں سے ${toUrduDigits(_score)} درست جوابات دیے۔',
        starsEarned: stars,
        accentColor: AppColors.plum,
        buttonText: 'زبردست!',
      );
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.grade.quiz.length;
    final progress = (_index + 1) / total;
    final isCorrect = _selectedOption == _current.correctIndex;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('🧠 ${widget.grade.title} کوئز'),
          actions: [
            Padding(
              padding: const EdgeInsets.only(left: 14),
              child: Center(
                child: StatPill(
                  emoji: '✅',
                  value: toUrduDigits(_score),
                  background: AppColors.leafLight,
                  foreground: AppColors.leaf,
                ),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'سوال ${toUrduDigits(_index + 1)} از ${toUrduDigits(total)}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${toUrduDigits((progress * 100).round())}٪',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.plum,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  backgroundColor: AppColors.plumLight,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(AppColors.plum),
                ),
              ),
              const SizedBox(height: 18),

              // Question card
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: AppColors.plum.withValues(alpha: 0.25),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.plum.withValues(alpha: 0.08),
                              blurRadius: 12,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Text(
                          _current.question,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Options
                      ...List.generate(_current.options.length, (optIdx) {
                        final text = _current.options[optIdx];
                        Color bg = AppColors.card;
                        Color border = AppColors.softBorder;
                        Color textColor = AppColors.ink;
                        IconData? icon;

                        if (_answered) {
                          if (optIdx == _current.correctIndex) {
                            bg = AppColors.leafLight;
                            border = AppColors.leaf;
                            textColor = const Color(0xFF14532D);
                            icon = Icons.check_circle_rounded;
                          } else if (optIdx == _selectedOption) {
                            bg = AppColors.coralLight;
                            border = AppColors.coral;
                            textColor = const Color(0xFF881337);
                            icon = Icons.cancel_rounded;
                          }
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Material(
                            color: bg,
                            borderRadius: BorderRadius.circular(18),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(18),
                              onTap: () => _selectOption(optIdx),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 220),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(color: border, width: 1.8),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 34,
                                      height: 34,
                                      decoration: BoxDecoration(
                                        color: border.withValues(alpha: 0.16),
                                        shape: BoxShape.circle,
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        toUrduDigits(optIdx + 1),
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: textColor,
                                          height: 1.3,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        text,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(color: textColor),
                                      ),
                                    ),
                                    if (icon != null)
                                      Icon(icon, color: border, size: 26),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),

                      // Feedback box
                      if (_answered) ...[
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isCorrect
                                ? AppColors.leafLight
                                : AppColors.saffronLight,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: isCorrect
                                  ? AppColors.leaf
                                  : AppColors.saffron,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${isCorrect ? "🎉" : "💪"} $_feedback',
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(
                                      color: isCorrect
                                          ? const Color(0xFF14532D)
                                          : const Color(0xFF92400E),
                                    ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _current.explanation,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              if (_answered) ...[
                const SizedBox(height: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.plum,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: _next,
                  child: Text(
                    _index < total - 1 ? 'اگلا سوال ←' : 'نتیجہ دیکھیں 🎉',
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
