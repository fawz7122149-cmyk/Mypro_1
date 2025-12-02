import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController text1 = TextEditingController();
  TextEditingController text2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: Text("")),
      body: Padding(

        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: text1,
              decoration: InputDecoration(
                labelText: "أدخل نص",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: text2,
              readOnly: true,
              decoration: InputDecoration(
                labelText: "الناتج",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("طباعة في الحقل الثاني"),
              onPressed: () {
                setState(() {
                  text2.text = text1.text;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
