import 'package:flutter/material.dart';

class Account extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Icon(
              Icons.person,
              size: 50,
            ),
            Text(
              "Account",
              style: TextStyle(fontSize: 30),
            )
          ],
        ),
      ),
    );
  }
}
