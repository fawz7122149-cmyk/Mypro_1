import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const[
          Icon(Icons.person , size: 100, color: Colors.blue),
          SizedBox(height: 20),
          Text("صفحة الحساب" , style: TextStyle(fontSize: 24)),
          ]
        ),
      ),
    );
  }
}
