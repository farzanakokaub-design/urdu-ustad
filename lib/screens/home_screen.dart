import 'package:material_ui/material_ui.dart';
import '../data/curriculum_data.dart';
import '../models/curriculum_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/urdu_widgets.dart';
import 'grade_screen.dart';

class HomeScreen extends StatelessWidget {
  final AppState appState;

  const HomeScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Top brand bar
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      'assets/images/app_icon.png',
                      width: 44,
                      height: 44,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'اردو اُستاد',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: AppColors.emeraldDark,
                                height: 1.55,
                              ),
                        ),
                        Text(
                          'جماعت اول تا ہشتم • خطِ نستعلیق',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                fontSize: 12.5,
                                color: AppColors.mutedInk,
                                height: 1.5,
                              ),
                        ),
                      ],
                    ),
                  ),
                  StatPill(
                    emoji: '⭐',
                    value: toUrduDigits(appState.stars),
                    background: AppColors.saffronLight,
                    foreground: const Color(0xFFB45309),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Warm Urdu Ustad Welcome Banner
              UstadBanner(
                title: 'السلام علیکم، ${appState.studentName}!',
                message:
                    'آئیے! آج ہم مل کر کھیل کھیل میں پیاری اردو سیکھیں اور نئے ستارے حاصل کریں۔',
                color: AppColors.emerald,
              ),
              const SizedBox(height: 14),

              // Mini stats row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    StatPill(
                      emoji: '🔥',
                      value: '${toUrduDigits(appState.streak)} دن تسلسل',
                      background: AppColors.mangoLight,
                      foreground: AppColors.mango,
                    ),
                    const SizedBox(width: 8),
                    StatPill(
                      emoji: '✨',
                      value: '${toUrduDigits(appState.xp)} پوائنٹس',
                      background: AppColors.plumLight,
                      foreground: AppColors.plum,
                    ),
                    const SizedBox(width: 8),
                    StatPill(
                      emoji: '🏅',
                      value: appState.rankTitle,
                      background: AppColors.skyLight,
                      foreground: AppColors.sky,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Section heading
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'اپنی جماعت منتخب کریں',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    '۸ جماعتیں',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.emerald,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Colorful 2-column grid of Class 1-8 cards
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: kAllGrades.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.92,
                ),
                itemBuilder: (ctx, index) {
                  final grade = kAllGrades[index];
                  return _GradeCard(
                    grade: grade,
                    progress: appState.progressForGrade(grade),
                    completedCount: appState.completedCountForGrade(grade),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => GradeScreen(
                            grade: grade,
                            appState: appState,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _GradeCard extends StatelessWidget {
  final GradeLevel grade;
  final double progress;
  final int completedCount;
  final VoidCallback onTap;

  const _GradeCard({
    required this.grade,
    required this.progress,
    required this.completedCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              colors: [grade.lightColor, AppColors.card],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            border: Border.all(
              color: grade.primaryColor.withValues(alpha: 0.28),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: grade.primaryColor.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: grade.primaryColor,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      grade.urduNumber,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),
                  ),
                  Text(
                    grade.emoji,
                    style: const TextStyle(fontSize: 28, height: 1.1),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                grade.title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w700,
                  height: 1.65,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Expanded(
                child: Text(
                  grade.themeSummary,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                    color: AppColors.mutedInk,
                    height: 1.65,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 7,
                  backgroundColor: grade.primaryColor.withValues(alpha: 0.14),
                  valueColor: AlwaysStoppedAnimation<Color>(grade.primaryColor),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${toUrduDigits(completedCount)} / ${toUrduDigits(grade.totalActivities)} مکمل',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 11.5,
                  color: grade.primaryColor,
                  fontWeight: FontWeight.w700,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
