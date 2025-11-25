import 'package:flutter/material.dart';

class Secondpage extends StatelessWidget {
  final String title;
  final String data;

  Secondpage(this.title, {required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(data),
      ),
    );
  }
}
