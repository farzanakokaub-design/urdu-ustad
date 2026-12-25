import 'dart:math';
import 'package:material_ui/material_ui.dart';
import '../models/curriculum_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/urdu_widgets.dart';

class MatchGameScreen extends StatefulWidget {
  final GradeLevel grade;
  final AppState appState;

  const MatchGameScreen({
    super.key,
    required this.grade,
    required this.appState,
  });

  @override
  State<MatchGameScreen> createState() => _MatchGameScreenState();
}

class _MatchGameScreenState extends State<MatchGameScreen> {
  late List<int> _rightOrder;
  int? _selectedLeft;
  int? _selectedRight;
  final Set<int> _matchedIndices = {};
  String _statusMessage = 'دائیں کالم سے ایک کارڈ اور بائیں کالم سے اس کی درست جوڑی چنیں!';
  bool _isError = false;
  int _mistakes = 0;

  @override
  void initState() {
    super.initState();
    _shuffleRight();
  }

  void _shuffleRight() {
    _rightOrder = List.generate(widget.grade.matchPairs.length, (i) => i);
    _rightOrder.shuffle(Random());
    // Ensure it isn't trivially identical order when there are 2+ pairs
    if (_rightOrder.length > 1 &&
        _rightOrder.every((val) => val == _rightOrder.indexOf(val))) {
      final first = _rightOrder.removeAt(0);
      _rightOrder.add(first);
    }
  }

  void _onTapLeft(int pairIdx) {
    if (_matchedIndices.contains(pairIdx)) return;
    setState(() {
      _selectedLeft = pairIdx;
      _isError = false;
    });
    _tryMatch();
  }

  void _onTapRight(int pairIdx) {
    if (_matchedIndices.contains(pairIdx)) return;
    setState(() {
      _selectedRight = pairIdx;
      _isError = false;
    });
    _tryMatch();
  }

  Future<void> _tryMatch() async {
    if (_selectedLeft == null || _selectedRight == null) return;
    final leftIdx = _selectedLeft!;
    final rightIdx = _selectedRight!;

    if (leftIdx == rightIdx) {
      setState(() {
        _matchedIndices.add(leftIdx);
        _selectedLeft = null;
        _selectedRight = null;
        _isError = false;
        _statusMessage = 'واہ! بالکل درست جوڑی ملی! 🎉';
      });
      if (_matchedIndices.length == widget.grade.matchPairs.length) {
        final stars = _mistakes == 0 ? 3 : (_mistakes <= 2 ? 2 : 1);
        await widget.appState.markActivityComplete(
          'match_${widget.grade.number}',
          bonusStars: stars,
          bonusXp: 40,
        );
        if (!mounted) return;
        await showCelebrationDialog(
          context,
          title: 'شاباش! تمام جوڑیاں مل گئیں',
          message: _mistakes == 0
              ? 'کمال! آپ نے ایک بھی غلطی نہیں کی!'
              : 'بہت خوب! آپ نے تمام ${toUrduDigits(widget.grade.matchPairs.length)} جوڑیاں مکمل کر لیں۔',
          starsEarned: stars,
          accentColor: AppColors.sky,
          buttonText: 'واپس جائیں',
        );
        if (mounted) Navigator.of(context).pop();
      }
    } else {
      setState(() {
        _mistakes++;
        _isError = true;
        _statusMessage = 'اوہ! یہ درست جوڑی نہیں، دوبارہ کوشش کریں 💪';
      });
      await Future<void>.delayed(const Duration(milliseconds: 550));
      if (!mounted) return;
      setState(() {
        _selectedLeft = null;
        _selectedRight = null;
      });
    }
  }

  void _reset() {
    setState(() {
      _matchedIndices.clear();
      _selectedLeft = null;
      _selectedRight = null;
      _mistakes = 0;
      _isError = false;
      _statusMessage = 'نیا کھیل شروع! درست جوڑیاں ملائیں۔';
      _shuffleRight();
    });
  }

  @override
  Widget build(BuildContext context) {
    final pairs = widget.grade.matchPairs;
    final palette = [
      AppColors.emerald,
      AppColors.coral,
      AppColors.sky,
      AppColors.mango,
      AppColors.plum,
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('🧩 جوڑیں ملائیں'),
          actions: [
            IconButton(
              tooltip: 'دوبارہ شروع کریں',
              onPressed: _reset,
              icon: const Icon(Icons.refresh_rounded),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _isError ? AppColors.coralLight : AppColors.skyLight,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: _isError
                        ? AppColors.coral.withValues(alpha: 0.45)
                        : AppColors.sky.withValues(alpha: 0.4),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      widget.grade.matchGameTitle,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.sky,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      _statusMessage,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: _isError ? AppColors.coral : AppColors.ink,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'مکمل: ${toUrduDigits(_matchedIndices.length)} / ${toUrduDigits(pairs.length)}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.emerald,
                    ),
                  ),
                  Text(
                    'غلطیاں: ${toUrduDigits(_mistakes)}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.mutedInk,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: SingleChildScrollView(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Right (first in RTL) column: Left values
                      Expanded(
                        child: Column(
                          children: List.generate(pairs.length, (i) {
                            final matched = _matchedIndices.contains(i);
                            final selected = _selectedLeft == i;
                            final pairColor = palette[i % palette.length];
                            return _MatchTile(
                              text: pairs[i].left,
                              matched: matched,
                              selected: selected,
                              isError: selected && _isError,
                              accentColor: matched ? pairColor : AppColors.sky,
                              onTap: () => _onTapLeft(i),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Left (second in RTL) column: Shuffled Right values
                      Expanded(
                        child: Column(
                          children: _rightOrder.map((pairIdx) {
                            final matched = _matchedIndices.contains(pairIdx);
                            final selected = _selectedRight == pairIdx;
                            final pairColor = palette[pairIdx % palette.length];
                            return _MatchTile(
                              text: pairs[pairIdx].right,
                              matched: matched,
                              selected: selected,
                              isError: selected && _isError,
                              accentColor: matched ? pairColor : AppColors.mango,
                              onTap: () => _onTapRight(pairIdx),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MatchTile extends StatelessWidget {
  final String text;
  final bool matched;
  final bool selected;
  final bool isError;
  final Color accentColor;
  final VoidCallback onTap;

  const _MatchTile({
    required this.text,
    required this.matched,
    required this.selected,
    required this.isError,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = matched
        ? accentColor.withValues(alpha: 0.16)
        : (isError
            ? AppColors.coralLight
            : (selected ? AppColors.saffronLight : AppColors.card));
    final border = matched
        ? accentColor
        : (isError
            ? AppColors.coral
            : (selected ? AppColors.saffron : AppColors.softBorder));

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: matched ? null : onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 68),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: border,
                width: (selected || matched) ? 2.2 : 1.3,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (matched)
                  Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: Icon(Icons.check_circle, color: accentColor, size: 18),
                  ),
                Flexible(
                  child: Text(
                    text,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: matched ? accentColor : AppColors.ink,
                      height: 1.75,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
