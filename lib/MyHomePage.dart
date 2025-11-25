import 'package:flutter/material.dart';
import 'package:lasttask/Account.dart';
import 'package:lasttask/Home.dart';
import 'package:lasttask/Search.dart';
import 'package:lasttask/Setting.dart';

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _bottomNavIndex = 0;
  List<Widget> _pages = [Home(), Search(), Setting(), Account()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_gettitle(_bottomNavIndex)),
      ),
      body: IndexedStack(index: _bottomNavIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _bottomNavIndex,
          unselectedItemColor: Colors.blueGrey,
          selectedItemColor: Colors.black,
          onTap: (index) {
            setState(() {
              _bottomNavIndex = index;
            });
          },
          items: [
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.home,
                  color: Colors.black,
                ),
                label: "Home"),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.search,
                  color: Colors.black,
                ),
                label: "Search"),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.settings,
                  color: Colors.black,
                ),
                label: "Setting"),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.person,
                  color: Colors.black,
                ),
                label: "Account")
          ]),
    );
  }

  String _gettitle(int index) {
    switch (index) {
      case 0:
        return "Home ";
      case 1:
        return "Search";
      case 2:
        return "Setting ";
      case 3:
        return "Account";
      default:
        return "Account";
    }
  }
}
