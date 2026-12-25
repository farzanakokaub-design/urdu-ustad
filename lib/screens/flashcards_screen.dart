import 'dart:math';
import 'package:material_ui/material_ui.dart';
import '../data/curriculum_data.dart';
import '../models/curriculum_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class FlashcardsScreen extends StatefulWidget {
  final AppState appState;
  final int? initialGrade;

  const FlashcardsScreen({
    super.key,
    required this.appState,
    this.initialGrade,
  });

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  int? _selectedGrade;
  int _index = 0;
  bool _showBack = false;
  late List<FlashCardItem> _deck;

  @override
  void initState() {
    super.initState();
    _selectedGrade = widget.initialGrade;
    _rebuildDeck();
  }

  void _rebuildDeck() {
    _deck = _selectedGrade == null
        ? List.from(kAllFlashcards)
        : kAllFlashcards.where((c) => c.gradeNumber == _selectedGrade).toList();
    _index = 0;
    _showBack = false;
  }

  void _shuffle() {
    setState(() {
      _deck.shuffle(Random());
      _index = 0;
      _showBack = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = _deck[_index];
    final mastered = widget.appState.masteredCards.contains(card.id);
    final gradeColor = kAllGrades[card.gradeNumber - 1].primaryColor;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.initialGrade == null) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '🃏 الفاظ بینک (فلیش کارڈز)',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                IconButton(
                  tooltip: 'الٹ پلٹ کریں',
                  onPressed: _shuffle,
                  icon: const Icon(Icons.shuffle_rounded),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _FilterChipBtn(
                    label: 'سب',
                    selected: _selectedGrade == null,
                    color: AppColors.emerald,
                    onTap: () => setState(() {
                      _selectedGrade = null;
                      _rebuildDeck();
                    }),
                  ),
                  ...kAllGrades.map((g) => _FilterChipBtn(
                        label: g.title,
                        selected: _selectedGrade == g.number,
                        color: g.primaryColor,
                        onTap: () => setState(() {
                          _selectedGrade = g.number;
                          _rebuildDeck();
                        }),
                      )),
                ],
              ),
            ),
            const SizedBox(height: 14),
          ],

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'کارڈ ${toUrduDigits(_index + 1)} از ${toUrduDigits(_deck.length)}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: gradeColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  'جماعت ${toUrduDigits(card.gradeNumber)} • ${card.category}',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: gradeColor,
                    fontWeight: FontWeight.w700,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Flip Card
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _showBack = !_showBack),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 260),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: _showBack ? AppColors.emeraldLight : AppColors.card,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: _showBack ? AppColors.emerald : gradeColor,
                    width: 2.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: gradeColor.withValues(alpha: 0.14),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(card.emoji, style: const TextStyle(fontSize: 54)),
                    const SizedBox(height: 14),
                    Text(
                      _showBack ? 'مطلب و وضاحت' : 'لفظ / اصطلاح',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: _showBack ? AppColors.emeraldDark : gradeColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _showBack ? card.back : card.front,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: _showBack ? 24 : 32,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      _showBack
                          ? 'دوبارہ دیکھنے کے لیے کارڈ کو ٹچ کریں'
                          : 'جواب دیکھنے کے لیے کارڈ کو ٹچ کریں 👆',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Mastery button
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              backgroundColor: mastered ? AppColors.leafLight : AppColors.card,
              foregroundColor: mastered ? AppColors.leaf : AppColors.ink,
              side: BorderSide(
                color: mastered ? AppColors.leaf : AppColors.softBorder,
                width: 1.8,
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            onPressed: () => widget.appState.toggleMasteredCard(card.id),
            icon: Icon(
              mastered ? Icons.check_circle_rounded : Icons.star_border_rounded,
            ),
            label: Text(mastered ? 'یاد ہو گیا ✓' : 'مجھے یہ یاد ہو گیا'),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.card,
                    foregroundColor: AppColors.ink,
                    side: const BorderSide(color: AppColors.softBorder),
                  ),
                  onPressed: () => setState(() {
                    _index = (_index - 1 + _deck.length) % _deck.length;
                    _showBack = false;
                  }),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('پچھلا'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: gradeColor,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => setState(() {
                    _index = (_index + 1) % _deck.length;
                    _showBack = false;
                  }),
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text('اگلا'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FilterChipBtn extends StatelessWidget {
  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  const _FilterChipBtn({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        selectedColor: color,
        backgroundColor: AppColors.card,
        labelStyle: TextStyle(
          color: selected ? Colors.white : AppColors.ink,
          fontWeight: FontWeight.w700,
          height: 1.5,
        ),
        side: BorderSide(color: selected ? color : AppColors.softBorder),
        onSelected: (_) => onTap(),
      ),
    );
  }
}
