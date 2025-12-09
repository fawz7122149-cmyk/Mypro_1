import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardPage extends StatefulWidget {
  final VoidCallback? onNext;
  final ValueListenable<int>? version;
  const DashboardPage({super.key, this.onNext, this.version});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  Future<_Stats> _loadStats() async {
    final p = await SharedPreferences.getInstance();
    final tasks = p.getStringList('tasks') ?? [];
    final done = p.getStringList('tasks_done') ?? [];
    final notes = p.getStringList('notes') ?? [];
    return _Stats(tasks: tasks.length, done: done.length, notes: notes.length);
  }

  @override
  Widget build(BuildContext context) {
    final base = Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0A0F1E), Color(0xFF0A3D62)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<_Stats>(
          future: _loadStats(),
          builder: (context, snapshot) {
            final stats = snapshot.data ?? const _Stats(tasks: 0, done: 0, notes: 0);
            final cards = [
              _StatCard(title: 'المهام', value: '${stats.tasks}', icon: Icons.checklist),
              _StatCard(title: 'مكتملة', value: '${stats.done}', icon: Icons.done_all),
              _StatCard(title: 'ملاحظات', value: '${stats.notes}', icon: Icons.sticky_note_2),
            ];
            return GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: cards,
            );
          },
        ),
      ),
    );

    final content = Stack(
      children: [
        base,
        Positioned(
          bottom: 16,
          right: 16,
          child: FloatingActionButton.small(onPressed: widget.onNext, child: const Icon(Icons.arrow_forward)),
        ),
      ],
    );

    if (widget.version == null) return content;
    return ValueListenableBuilder<int>(
      valueListenable: widget.version!,
      builder: (_, __, ___) => content,
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  const _StatCard({required this.title, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Theme.of(context).colorScheme.primary, const Color(0xFF0A0F1E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: c.primary.withValues(alpha: 0.25), blurRadius: 12, offset: const Offset(0, 6)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: c.onPrimary),
            const SizedBox(height: 12),
            Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: c.onPrimary)),
            const SizedBox(height: 8),
            Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: c.onPrimary)),
          ],
        ),
      ),
    );
  }
}

class _Stats {
  final int tasks;
  final int done;
  final int notes;
  const _Stats({required this.tasks, required this.done, required this.notes});
}
