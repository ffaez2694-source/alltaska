import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Icon(
              Icons.search,
              size: 50,
            ),
            Text(
              "Search",
              style: TextStyle(fontSize: 30),
            )
          ],
        ),
      ),
    );
  }
}
