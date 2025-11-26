import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.search, size: 100, color: Colors.blue),
            SizedBox(height: 20),
            Text("صفحة البحث", style: TextStyle(fontSize: 24)),
          ],
        )
    );
  }
}
