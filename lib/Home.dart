import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  TextEditingController _controller1 = TextEditingController();
  TextEditingController _controller2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            padding: EdgeInsets.only(top: 100),
            child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(children: [
                  TextField(
                    controller: _controller1,
                    decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black))),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextField(
                    controller: _controller2,
                    decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black))),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                      onPressed: () {
                        _controller2.text = _controller1.text;
                      },
                      child: Text("show")),
                ]))));
  }
}
