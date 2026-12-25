import 'package:material_ui/material_ui.dart';
import 'screens/flashcards_screen.dart';
import 'screens/home_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/settings_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  await appState.init();
  runApp(UrduUstadApp(appState: appState));
}

class UrduUstadApp extends StatelessWidget {
  final AppState appState;

  const UrduUstadApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return MaterialApp(
          title: 'اردو اُستاد',
          debugShowCheckedModeBanner: false,
          theme: buildUrduTheme(appState.fontChoice, appState.textScale),
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: _MainShell(appState: appState),
          ),
        );
      },
    );
  }
}

class _MainShell extends StatefulWidget {
  final AppState appState;

  const _MainShell({required this.appState});

  @override
  State<_MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<_MainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(appState: widget.appState),
      FlashcardsScreen(appState: widget.appState),
      ProgressScreen(appState: widget.appState),
      SettingsScreen(appState: widget.appState),
    ];

    return Scaffold(
      body: SafeArea(child: screens[_tab]),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.card,
          border: Border(top: BorderSide(color: AppColors.softBorder)),
        ),
        child: NavigationBar(
          selectedIndex: _tab,
          backgroundColor: AppColors.card,
          indicatorColor: AppColors.emeraldLight,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          onDestinationSelected: (idx) => setState(() => _tab = idx),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book_rounded, color: AppColors.emerald),
              label: 'اسباق',
            ),
            NavigationDestination(
              icon: Icon(Icons.style_outlined),
              selectedIcon: Icon(Icons.style_rounded, color: AppColors.emerald),
              label: 'الفاظ بینک',
            ),
            NavigationDestination(
              icon: Icon(Icons.emoji_events_outlined),
              selectedIcon: Icon(Icons.emoji_events_rounded, color: AppColors.emerald),
              label: 'ترقی',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings_rounded, color: AppColors.emerald),
              label: 'ترتیبات',
            ),
          ],
        ),
      ),
    );
  }
}
