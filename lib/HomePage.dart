import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.home, size: 100, color: Colors.blue),
            SizedBox(height: 20),
            Text("الصفحة الرئيسية", style: TextStyle(fontSize: 24)),
          ],

        )
    );

  }

}
