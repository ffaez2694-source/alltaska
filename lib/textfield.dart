import 'package:flutter/material.dart';
import 'package:lasttask/Secondpage.dart';

class Mytextfieldtest extends StatefulWidget {
  @override
  _Mytextfieldteststate createState() => _Mytextfieldteststate();
}

class _Mytextfieldteststate extends State<Mytextfieldtest> {
  TextEditingController _controller1 = TextEditingController();
  TextEditingController _controller2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: 100),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                      onPressed: () {
                        _controller2.text = _controller1.text;
                      },
                      child: Text("show")),
                  ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    Secondpage("b", data: _controller1.text)));
                      },
                      child: Text("pass"))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
