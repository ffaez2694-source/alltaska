import 'package:flutter/material.dart';

class Setting extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Icon(
              Icons.settings,
              size: 50,
            ),
            Text(
              "Setting",
              style: TextStyle(fontSize: 30),
            )
          ],
        ),
      ),
    );
  }
}
