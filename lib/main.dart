import 'package:flutter/material.dart';
import 'second_page.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: FirstPage(),
  ));
}

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  final TextEditingController field1 = TextEditingController();
  final TextEditingController field2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("تكليف الـ TextField"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 5,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            Text( "",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 30),

            // الحقل الأول
            TextField(
              controller: field1,
              decoration: InputDecoration(
                labelText: "الحقل الأول",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit),
              ),
            ),

            SizedBox(height: 20),

            // الحقل الثاني
            TextField(
              controller: field2,
              decoration: InputDecoration(
                labelText: "الحقل الثاني",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.copy),
              ),
            ),

            SizedBox(height: 30),

            // زر نسخ النص
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  field2.text = field1.text;
                });
              },
              icon: Icon(Icons.content_copy),
              label: Text("نسخ النص إلى الحقل الثاني"),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 14),
                textStyle: TextStyle(fontSize: 18),
                backgroundColor: Colors.green,
              ),
            ),

            SizedBox(height: 20),

            // زر الانتقال لصفحة ثانية
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SecondPage(receivedText: field1.text),
                  ),
                );
              },
              icon: Icon(Icons.arrow_forward),
              label: Text("الانتقال لصفحة أخرى مع تمرير البيانات"),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 14),
                textStyle: TextStyle(fontSize: 18),
                backgroundColor: Colors.blueAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
