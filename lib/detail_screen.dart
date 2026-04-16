import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  String userName;
  DetailScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Details Screen")),
      body: Column(children: [Text('Username $userName')]),
    );
  }
}
