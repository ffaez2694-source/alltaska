import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Icon(
              Icons.home,
              size: 50,
            ),
            Text(
              "Home",
              style: TextStyle(fontSize: 30),
            )
          ],
        ),
      ),
    );
  }
}
