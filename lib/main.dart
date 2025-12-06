import 'package:flutter/material.dart';

void main() => runApp(TasbeehApp());

class TasbeehApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مسبحة بسيطة',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Roboto',
      ),
      home: TasbeehHome(),
    );
  }
}

class TasbeehHome extends StatefulWidget {
  @override
  _TasbeehHomeState createState() => _TasbeehHomeState();
}

class _TasbeehHomeState extends State<TasbeehHome> {
  int _count = 0;
  int _rounds = 0;
  final int _roundSize = 33; // عدد التسبيحات لكل دورة (يمكن تغييره)
  List<String> _dhikr = [
    'سبحان الله',
    'الحمد لله',
    'الله أكبر',
  ];
  int _dhikrIndex = 0;

  void _increment() {
    setState(() {
      _count++;
      if (_count % _roundSize == 0) _rounds++;
      _dhikrIndex = (_dhikrIndex + 1) % _dhikr.length;
    });
  }

  void _reset() {
    setState(() {
      _count = 0;
      _rounds = 0;
      _dhikrIndex = 0;
    });
  }

  void _decrement() {
    setState(() {
      if (_count > 0) {
        _count--;
        // إعادة حساب الدورة ومؤشر الذكر
        _rounds = (_count / _roundSize).floor();
        _dhikrIndex = (_dhikrIndex - 1) % _dhikr.length;
        if (_dhikrIndex < 0) _dhikrIndex += _dhikr.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('مسبحة بسيطة'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'الذكر الحالي',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 8),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12.0),
                child: Column(
                  children: [
                    Text(
                      _dhikr[_dhikrIndex],
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),
                    Text('عدد التسبيح: $_count', style: TextStyle(fontSize: 18)),
                    SizedBox(height: 6),
                    Text('الدورات المكتملة: $_rounds', style: TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: _decrement,
                  icon: Icon(Icons.remove),
                  label: Text('تراجع'),
                  style: ElevatedButton.styleFrom(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
                ),

                ElevatedButton.icon(
                  onPressed: _increment,
                  icon: Icon(Icons.add),
                  label: Text('سبح'),
                  style: ElevatedButton.styleFrom(padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16)),
                ),

                ElevatedButton.icon(
                  onPressed: _reset,
                  icon: Icon(Icons.refresh),
                  label: Text('إعادة'),
                  style: ElevatedButton.styleFrom(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
                ),
              ],
            ),

            SizedBox(height: 24),

            Text("ffff", textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
