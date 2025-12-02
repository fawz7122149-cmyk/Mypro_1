import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:const [
          Icon(Icons.settings , size: 100, color: Colors.blue),
          SizedBox(height: 20),
          Text("صفحة الإعدادات" , style: TextStyle(fontSize: 24)),
          ]
        ),
      ),
    );
  }
}
