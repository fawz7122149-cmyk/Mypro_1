import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TasksPage extends StatefulWidget {
  final VoidCallback? onNext;
  final VoidCallback? onDataChanged;
  const TasksPage({super.key, this.onNext, this.onDataChanged});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final List<String> tasks = [];
  final Set<int> done = {};
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    tasks
      ..clear()
      ..addAll(p.getStringList('tasks') ?? ['مراجعة البريد','إكمال التقرير','الاتصال بالعميل','تحضير العرض']);
    done
      ..clear()
      ..addAll((p.getStringList('tasks_done') ?? []).map(int.parse));
    setState(() {});
  }

  Future<void> _saveTasks() async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList('tasks', tasks);
  }

  Future<void> _saveDone() async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList('tasks_done', done.map((e) => e.toString()).toList());
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0A0F1E), Color(0xFF0A3D62)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length + 1,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              if (index == 0) {
                return TextField(
                  controller: controller,
                  decoration: const InputDecoration(labelText: 'أضف مهمة', border: OutlineInputBorder(), prefixIcon: Icon(Icons.add_task)),
                  onSubmitted: (v) async {
                    final t = v.trim();
                    if (t.isEmpty) return;
                    setState(() {
                      tasks.add(t);
                      controller.clear();
                    });
                    await _saveTasks();
                  },
                );
              }
              final i = index - 1;
              final title = tasks[i];
              final checked = done.contains(i);
              return Card(
                child: ListTile(
                  leading: Checkbox(
                    value: checked,
                    onChanged: (v) async {
                      setState(() {
                        if (v == true) {
                          done.add(i);
                        } else {
                          done.remove(i);
                        }
                      });
                      await _saveDone();
                      if (mounted && widget.onDataChanged != null) widget.onDataChanged!();
                    },
                  ),
                  title: Text(title),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      setState(() {
                        tasks.removeAt(i);
                        // shift done indices > i down by 1
                        final updated = <int>{};
                        for (final d in done) {
                          if (d == i) continue;
                          updated.add(d > i ? d - 1 : d);
                        }
                        done
                          ..clear()
                          ..addAll(updated);
                      });
                      await _saveTasks();
                      await _saveDone();
                      // trigger external refresh if provided
                      if (mounted && widget.onDataChanged != null) widget.onDataChanged!();
                    },
                  ),
                ),
              );
            },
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
