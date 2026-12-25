import 'package:material_ui/material_ui.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  final AppState appState;

  const SettingsScreen({super.key, required this.appState});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Future<void> _editName() async {
    final controller = TextEditingController(text: widget.appState.studentName);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('طالب علم کا نام'),
          content: TextField(
            controller: controller,
            textAlign: TextAlign.right,
            decoration: const InputDecoration(
              hintText: 'اپنا پیارا نام لکھیں...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('منسوخ'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.emerald,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(ctx).pop(controller.text),
              child: const Text('محفوظ کریں'),
            ),
          ],
        ),
      ),
    );
    if (result != null) {
      await widget.appState.setStudentName(result);
    }
  }

  Future<void> _confirmReset() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('پیش رفت صاف کریں؟'),
          content: const Text(
            'کیا آپ تمام ستارے، پوائنٹس اور مکمل کیے گئے اسباق دوبارہ صفر سے شروع کرنا چاہتے ہیں؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('نہیں'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.coral,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('جی ہاں، صاف کریں'),
            ),
          ],
        ),
      ),
    );
    if (ok == true) {
      await widget.appState.resetProgress();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تمام پیش رفت دوبارہ ترتیب دے دی گئی۔')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.appState;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        Text('⚙️ ترتیبات', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 14),

        // Student profile
        Card(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: AppColors.emeraldLight,
              child: Text('🎓', style: TextStyle(fontSize: 22)),
            ),
            title: Text('طالب علم: ${state.studentName}'),
            subtitle: const Text('نام تبدیل کرنے کے لیے ٹچ کریں'),
            trailing: const Icon(Icons.edit_rounded, color: AppColors.emerald),
            onTap: _editName,
          ),
        ),
        const SizedBox(height: 16),

        // Font selector
        Text(
          '✒️ اردو رسم الخط (نستعلیق فونٹ)',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        ...UrduFontChoice.values.map((choice) {
          final selected = state.fontChoice == choice;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: selected ? AppColors.emeraldLight : AppColors.card,
              borderRadius: BorderRadius.circular(20),
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => state.setFontChoice(choice),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: selected
                          ? AppColors.emerald
                          : AppColors.softBorder,
                      width: selected ? 2 : 1.2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        selected
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: selected
                            ? AppColors.emerald
                            : AppColors.mutedInk,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              choice.urduName,
                              style: TextStyle(
                                fontFamily: choice.family,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                height: 1.85,
                                color: AppColors.ink,
                              ),
                            ),
                            Text(
                              '${choice.subtitle} • ${choice.licenseTag}',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),

        // Live Nastaliq Preview
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.saffronLight,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.saffron.withValues(alpha: 0.45)),
          ),
          child: Text(
            'نمونہ: "اردو ہماری قومی اور خوبصورت زبان ہے۔ لب پہ آتی ہے دعا بن کے تمنا میری!"',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: const Color(0xFF78350F),
            ),
          ),
        ),
        const SizedBox(height: 18),

        // Text size slider
        Text(
          '🔠 حروف کا سائز',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              children: [
                Slider(
                  value: state.textScale,
                  min: 0.9,
                  max: 1.35,
                  divisions: 9,
                  activeColor: AppColors.emerald,
                  onChanged: (v) => state.setTextScale(v),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('چھوٹا'),
                    Text(
                      '${(state.textScale * 100).round()}%',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const Text('بڑا'),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),

        // Play Store Compliance & Privacy info
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🛡️ بچوں کی حفاظت اور پرائیویسی',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.emeraldDark,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '• یہ ایپ مکمل طور پر آف لائن چلتی ہے۔\n'
                  '• کوئی اشتہارات نہیں، کوئی ٹریکنگ نہیں اور کوئی ذاتی ڈیٹا باہر نہیں بھیجا جاتا۔\n'
                  '• تمام فانٹس (مہر نستعلیق اور نوٹو نستعلیق اردو) گوگل پلے اسٹور کے لیے اوپن لائسنس یافتہ ہیں۔',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.coral,
            side: const BorderSide(color: AppColors.coral),
            padding: const EdgeInsets.symmetric(vertical: 13),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          onPressed: _confirmReset,
          icon: const Icon(Icons.restart_alt_rounded),
          label: const Text('تمام پیش رفت دوبارہ ترتیب دیں'),
        ),
      ],
    );
  }
}
