import 'package:material_ui/material_ui.dart';
import '../data/curriculum_data.dart';
import '../models/curriculum_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/urdu_widgets.dart';

class ProgressScreen extends StatelessWidget {
  final AppState appState;

  const ProgressScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final totalPossible =
        kAllGrades.fold<int>(0, (sum, g) => sum + g.totalActivities);
    final totalDone = kAllGrades.fold<int>(
      0,
      (sum, g) => sum + appState.completedCountForGrade(g),
    );
    final overallPct =
        totalPossible == 0 ? 0 : ((totalDone / totalPossible) * 100).round();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        Text(
          '🏅 میری ترقی اور انعامات',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 12),

        UstadBanner(
          title: appState.rankTitle,
          message:
              'مجموعی کارکردگی: ${toUrduDigits(overallPct)}٪ — آپ نے ${toUrduDigits(appState.masteredCards.length)} فلیش کارڈز بھی یاد کیے ہیں۔',
          color: AppColors.indigo,
        ),
        const SizedBox(height: 14),

        // 3 KPI tiles
        Row(
          children: [
            Expanded(
              child: _KpiCard(
                emoji: '⭐',
                value: toUrduDigits(appState.stars),
                label: 'ستارے',
                color: AppColors.saffron,
                bg: AppColors.saffronLight,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _KpiCard(
                emoji: '✨',
                value: toUrduDigits(appState.xp),
                label: 'پوائنٹس',
                color: AppColors.plum,
                bg: AppColors.plumLight,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _KpiCard(
                emoji: '🔥',
                value: toUrduDigits(appState.streak),
                label: 'تسلسل دن',
                color: AppColors.mango,
                bg: AppColors.mangoLight,
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),

        Text('🎖️ انعامی تمغے', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: kBadges.map((b) {
            final unlocked = appState.stars >= b.requiredStars;
            return Container(
              width: (MediaQuery.of(context).size.width - 42) / 2,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: unlocked
                    ? b.color.withValues(alpha: 0.12)
                    : AppColors.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: unlocked ? b.color : AppColors.softBorder,
                  width: unlocked ? 1.8 : 1.2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Opacity(
                        opacity: unlocked ? 1 : 0.35,
                        child: Text(
                          b.emoji,
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                      if (unlocked)
                        Icon(Icons.verified_rounded, color: b.color, size: 20)
                      else
                        const Icon(
                          Icons.lock_outline_rounded,
                          color: AppColors.mutedInk,
                          size: 18,
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    b.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: unlocked ? AppColors.ink : AppColors.mutedInk,
                    ),
                  ),
                  Text(
                    b.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 22),

        Text(
          '📊 جماعت وار پیش رفت',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 10),
        ...kAllGrades.map((grade) {
          final done = appState.completedCountForGrade(grade);
          final progress = appState.progressForGrade(grade);
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.softBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${grade.emoji} ${grade.title}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      '${toUrduDigits(done)} / ${toUrduDigits(grade.totalActivities)}',
                      style: TextStyle(
                        color: grade.primaryColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: grade.lightColor,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(grade.primaryColor),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String emoji;
  final String value;
  final String label;
  final Color color;
  final Color bg;

  const _KpiCard({
    required this.emoji,
    required this.value,
    required this.label,
    required this.color,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: color,
              height: 1.5,
            ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 12.5,
              color: AppColors.ink,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
