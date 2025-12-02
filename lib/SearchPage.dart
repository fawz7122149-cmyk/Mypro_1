import 'package:flutter/material.dart';
import 'DetailScreen.dart';
import 'list.dart';

class SearchPage extends StatelessWidget {
  final List<String> items = [
    "العنصر الأول",
    "العنصر الثاني",
    "العنصر الثالث",
    "العنصر الرابع",
    "العنصر الخامس",
  ];




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("")),
      body: ListView(
        children: [
          Column(
            children: [
              ListTile(
                title: Text("Search Page1"),
                subtitle: Text("Decraption of search page1"),
                leading: Icon(Icons.search),
                trailing: Text("2025"),
              ),
              ListTile(
                title: Text("Search Page2"),
                subtitle: Text("Decraption of search page2"),
                leading: Icon(Icons.search),
                trailing: Text("2024"),
              ),
              ListTile(
                title: Text("Search Page3"),
                subtitle: Text("Decraption of search page3"),
                leading: Icon(Icons.search),
                trailing: Text("2023"),
              )
            ],
          )
        ],
      )
    );
  }
}

