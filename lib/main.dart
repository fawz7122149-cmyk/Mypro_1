import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'pages/dashboard_page.dart';
import 'pages/tasks_page.dart';
import 'pages/notes_page.dart';
import 'pages/settings_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(const Diary());
}
class Diary extends StatefulWidget {
  const Diary({super.key});

  @override
  State<Diary> createState() => _SixScreensAppState();
}

class _SixScreensAppState extends State<Diary> {
  bool isDark = false;
  int index = 0;
  final ValueNotifier<int> dataVersion = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final p = await SharedPreferences.getInstance();
    isDark = p.getBool('dark_mode') ?? false;
    index = p.getInt('current_index') ?? 0;
    if (mounted) setState(() {});
  }

  Future<void> _setDark(bool v) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('dark_mode', v);
    setState(() => isDark = v);
  }

  Future<void> _setIndex(int i) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('current_index', i);
    setState(() => index = i);
  }

  void _goNext() {
    final total = _pagesLength;
    _setIndex((index + 1) % total);
  }

  void _notifyDataChanged() {
    dataVersion.value++;
  }

  int get _pagesLength => 5;

  @override
  Widget build(BuildContext context) {
    final light = ColorScheme.fromSeed(seedColor: const Color(0xFF0A84FF));
    final dark = ColorScheme.fromSeed(seedColor: const Color(0xFF0A84FF), brightness: Brightness.dark);
    final titles = [
      'لوحة التحكم',
      'المهام',
      'الملاحظات',
      'الإعدادات',
      'الملف الشخصي',
    ];
    final pages = [
      DashboardPage(onNext: _goNext, version: dataVersion),
      TasksPage(onNext: _goNext, onDataChanged: _notifyDataChanged),
      NotesPage(onNext: _goNext, onDataChanged: _notifyDataChanged),
      SettingsPage(darkMode: isDark, onDarkModeChanged: _setDark, onNext: _goNext),
      ProfilePage(onNext: _goNext),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'دفتر يوميات',
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: light,
        scaffoldBackgroundColor: light.surface,
        appBarTheme: const AppBarTheme(centerTitle: true, backgroundColor: Colors.transparent, surfaceTintColor: Colors.transparent),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedItemColor: light.primary,
          unselectedItemColor: light.onSurfaceVariant,
          backgroundColor: light.surface,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: dark,
        scaffoldBackgroundColor: dark.surface,
        appBarTheme: const AppBarTheme(centerTitle: true, backgroundColor: Colors.transparent, surfaceTintColor: Colors.transparent),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedItemColor: dark.primary,
          unselectedItemColor: dark.onSurfaceVariant,
          backgroundColor: dark.surface,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text(titles[index]),
          elevation: 0,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0A3D62), Color(0xFF0A0F1E)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        body: IndexedStack(index: index, children: pages),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: index,
          onTap: _setIndex,
          selectedItemColor: Theme.of(context).colorScheme.primary,
          unselectedItemColor: Theme.of(context).colorScheme.onSurfaceVariant,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'لوحة'),
            BottomNavigationBarItem(icon: Icon(Icons.check_circle), label: 'مهام'),
            BottomNavigationBarItem(icon: Icon(Icons.note_alt), label: 'ملاحظات'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'إعدادات'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'ملف'),
          ],
        ),
      ),
    );
  }
}

