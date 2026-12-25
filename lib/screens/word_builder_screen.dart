import 'dart:math';
import 'package:material_ui/material_ui.dart';
import '../models/curriculum_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/urdu_widgets.dart';

class _LetterTile {
  final int uid;
  final String letter;
  const _LetterTile(this.uid, this.letter);
}

class WordBuilderScreen extends StatefulWidget {
  final GradeLevel grade;
  final AppState appState;

  const WordBuilderScreen({
    super.key,
    required this.grade,
    required this.appState,
  });

  @override
  State<WordBuilderScreen> createState() => _WordBuilderScreenState();
}

class _WordBuilderScreenState extends State<WordBuilderScreen> {
  int _index = 0;
  List<_LetterTile> _pool = [];
  List<_LetterTile> _chosen = [];
  bool _isSolved = false;
  bool _isWrong = false;

  WordBuilderItem get _current => widget.grade.wordBuilders[_index];

  @override
  void initState() {
    super.initState();
    _loadWord();
  }

  void _loadWord() {
    final chunks = _current.letterChunks;
    _pool = List.generate(chunks.length, (i) => _LetterTile(i, chunks[i]));
    _pool.shuffle(Random());
    // Shuffle once more if it accidentally matches target order
    if (_pool.length > 1 && _pool.map((t) => t.letter).join() == _current.targetWord) {
      final first = _pool.removeAt(0);
      _pool.add(first);
    }
    _chosen = [];
    _isSolved = false;
    _isWrong = false;
  }

  void _pickTile(_LetterTile tile) {
    if (_isSolved) return;
    setState(() {
      _pool.remove(tile);
      _chosen.add(tile);
      _isWrong = false;
    });
    if (_pool.isEmpty) {
      final built = _chosen.map((t) => t.letter).join();
      if (built == _current.targetWord) {
        setState(() => _isSolved = true);
      } else {
        setState(() => _isWrong = true);
      }
    }
  }

  void _returnTile(_LetterTile tile) {
    if (_isSolved) return;
    setState(() {
      _chosen.remove(tile);
      _pool.add(tile);
      _isWrong = false;
    });
  }

  void _clearAll() {
    setState(() {
      _pool.addAll(_chosen);
      _chosen.clear();
      _isWrong = false;
      _isSolved = false;
    });
  }

  void _showHint() {
    final expected = _current.letterChunks;
    final nextPos = _chosen.length;
    if (nextPos >= expected.length || _isSolved) return;
    final targetLetter = expected[nextPos];
    final match = _pool.where((t) => t.letter == targetLetter).firstOrNull;
    if (match != null) {
      _pickTile(match);
    }
  }

  Future<void> _next() async {
    if (_index < widget.grade.wordBuilders.length - 1) {
      setState(() {
        _index++;
        _loadWord();
      });
    } else {
      await widget.appState.markActivityComplete(
        'builder_${widget.grade.number}',
        bonusStars: 2,
        bonusXp: 35,
      );
      if (!mounted) return;
      await showCelebrationDialog(
        context,
        title: 'کمال! تمام الفاظ بنا لیے',
        message: 'آپ حروف جوڑنے کے ماہر بن گئے ہیں!',
        starsEarned: 2,
        accentColor: AppColors.mango,
        buttonText: 'شاباش!',
      );
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.grade.wordBuilders.length;
    final assembled = _chosen.map((t) => t.letter).join();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('🔤 الفاظ بنائیں (جوڑ توڑ)')),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'لفظ ${toUrduDigits(_index + 1)} از ${toUrduDigits(total)}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _isSolved ? null : _showHint,
                    icon: const Icon(Icons.lightbulb_outline_rounded, size: 18),
                    label: const Text('اشارہ لیں'),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Hint card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.mangoLight,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: AppColors.mango.withValues(alpha: 0.35),
                  ),
                ),
                child: Column(
                  children: [
                    Text(_current.emoji, style: const TextStyle(fontSize: 48)),
                    const SizedBox(height: 6),
                    Text(
                      _current.hint,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: const Color(0xFF9A3412),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Assembled word live Nastaliq preview
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                constraints: const BoxConstraints(minHeight: 112),
                decoration: BoxDecoration(
                  color: _isSolved
                      ? AppColors.leafLight
                      : (_isWrong ? AppColors.coralLight : AppColors.card),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: _isSolved
                        ? AppColors.leaf
                        : (_isWrong ? AppColors.coral : AppColors.softBorder),
                    width: 2,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      assembled.isEmpty
                          ? 'نیچے سے حروف پر کلک کریں...'
                          : assembled,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: assembled.isEmpty ? 18 : 34,
                        color: _isSolved
                            ? AppColors.leaf
                            : (_isWrong
                                ? AppColors.coral
                                : (assembled.isEmpty
                                    ? AppColors.mutedInk
                                    : AppColors.ink)),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (_chosen.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: _chosen.map((tile) {
                          return ActionChip(
                            label: Text(
                              tile.letter,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            backgroundColor: _isSolved
                                ? Colors.white
                                : AppColors.saffronLight,
                            side: BorderSide(
                              color: _isSolved
                                  ? AppColors.leaf
                                  : AppColors.saffron,
                            ),
                            onPressed: () => _returnTile(tile),
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),

              if (_isSolved)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.leafLight,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    '🎉 شاباش! درست لفظ "${_current.targetWord}" بن گیا!',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: const Color(0xFF14532D),
                    ),
                  ),
                ),
              if (_isWrong)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.coralLight,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'ترتیب درست نہیں — کسی حرف پر کلک کر کے واپس رکھیں یا صاف کریں۔',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.coral,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              const SizedBox(height: 18),

              // Available letter tiles
              Expanded(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 12,
                  children: _pool.map((tile) {
                    return Material(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(18),
                      child: InkWell(
                        onTap: () => _pickTile(tile),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          width: 68,
                          height: 68,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: AppColors.mango.withValues(alpha: 0.45),
                              width: 1.8,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.mango.withValues(alpha: 0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Text(
                            tile.letter,
                            style: Theme.of(context).textTheme.displaySmall
                                ?.copyWith(
                                  fontSize: 30,
                                  color: AppColors.mango,
                                  height: 1.6,
                                ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              Row(
                children: [
                  if (_chosen.isNotEmpty && !_isSolved) ...[
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: _clearAll,
                        child: const Text('صاف کریں'),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  if (_isSolved)
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mango,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                        onPressed: _next,
                        child: Text(
                          _index < total - 1
                              ? 'اگلا لفظ ←'
                              : 'مکمل کریں 🎉',
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
