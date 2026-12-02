import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("مكتبتي"),
        ),
        body: Card(
          child: ListTile(
            leading: Image.network(
              "https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=100",
              width: 50,
              height: 70,
              fit: BoxFit.cover,
            ),
            title: Text("شجرة اليوم"),
            subtitle: Text("الكاتب: سارة"),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              print("بركت على كتاب شجرة اليوم");
            },
          ),
        ),
      ),
    );
  }
}