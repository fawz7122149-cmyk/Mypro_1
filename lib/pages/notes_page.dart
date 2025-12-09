import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotesPage extends StatefulWidget {
  final VoidCallback? onNext;
  final VoidCallback? onDataChanged;
  const NotesPage({super.key, this.onNext, this.onDataChanged});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final List<String> notes = [];
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _loadNotes() async {
    final p = await SharedPreferences.getInstance();
    notes
      ..clear()
      ..addAll(p.getStringList('notes') ?? ['فكرة التطبيق','قائمة التسوق','نقاط الاجتماع']);
    setState(() {});
  }

  Future<void> _saveNotes() async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList('notes', notes);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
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
                  TextField(
                    controller: controller,
                    decoration: const InputDecoration(labelText: 'أضف ملاحظة', border: OutlineInputBorder(), prefixIcon: Icon(Icons.note_add)),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.separated(
                      itemCount: notes.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            leading: const CircleAvatar(child: Icon(Icons.note)),
                            title: Text(notes[index]),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () async {
                                setState(() {
                                  notes.removeAt(index);
                                });
                                await _saveNotes();
                                if (mounted && widget.onDataChanged != null) widget.onDataChanged!();
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton.small(onPressed: widget.onNext, child: const Icon(Icons.arrow_forward)),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final t = controller.text.trim();
          if (t.isNotEmpty) {
            setState(() {
              notes.add(t);
              controller.clear();
            });
            await _saveNotes();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
