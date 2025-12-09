import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  final bool darkMode;
  final ValueChanged<bool> onDarkModeChanged;
  final VoidCallback? onNext;
  const SettingsPage({super.key, required this.darkMode, required this.onDarkModeChanged, this.onNext});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifications = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    notifications = p.getBool('notifications') ?? true;
    setState(() {});
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('notifications', notifications);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0A0F1E), Color(0xFF0A3D62)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SwitchListTile(
                    value: widget.darkMode,
                    title: const Text('الوضع الداكن'),
                    onChanged: (v) => widget.onDarkModeChanged(v),
                    secondary: const Icon(Icons.dark_mode),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    value: notifications,
                    title: const Text('الإشعارات'),
                    onChanged: (v) async {
                      setState(() => notifications = v);
                      await _save();
                    },
                    secondary: const Icon(Icons.notifications),
                  ),
                  const SizedBox(height: 8),
                  const SizedBox(height: 8),
                  const SizedBox(height: 24),
                  ListTile(
                    leading: const Icon(Icons.info),
                    title: const Text('حول التطبيق'),
                    subtitle: const Text('تطبيق بست واجهات بألوان متناسقة وتخزين محلي'),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          right: 16,
          child: FloatingActionButton.small(onPressed: widget.onNext, child: const Icon(Icons.arrow_forward)),
        ),
      ],
    );
  }
}
