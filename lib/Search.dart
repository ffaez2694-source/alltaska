import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView(
      children: [
        ListTile(
          title: Text(
            "Home",
          ),
          subtitle: Text(
            "Home",
          ),
          leading: Icon(
            Icons.home,
          ),
          trailing: Icon(
            Icons.autorenew_rounded,
          ),
        ),
        ListTile(
          title: Text(
            "Search",
          ),
          subtitle: Text(
            "Search",
          ),
          leading: Icon(
            Icons.search,
          ),
          trailing: Icon(
            Icons.autorenew_rounded,
          ),
        ),
        ListTile(
          title: Text(
            "Setting",
          ),
          subtitle: Text(
            "Setting",
          ),
          leading: Icon(
            Icons.settings,
          ),
          trailing: Icon(
            Icons.autorenew_rounded,
          ),
        ),
        ListTile(
          title: Text(
            "Account",
          ),
          subtitle: Text(
            "Account",
          ),
          leading: Icon(
            Icons.person,
          ),
          trailing: Icon(
            Icons.autorenew_rounded,
          ),
        )
      ],
    ));
  }
}
