import 'package:flutter/material.dart';

class MyAppCounter extends StatefulWidget {
  @override
  _MyAppCounterState createState() => _MyAppCounterState();
}

class _MyAppCounterState extends State<MyAppCounter> {
  int counter1 = 0;
  int counter2 = 0;
  int counter3 = 0;

  void updatecounter1() {
    setState(() {
      counter1++;
    });
  }

  void updatecounter2() {
    setState(() {
      counter2++;
    });
  }

  void updatecounter3() {
    setState(() {
      counter3++;
    });
  }

  void initcounter() {
    setState(() {
      counter1 = 0;
      counter2 = 0;
      counter3 = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: Scaffold(
          backgroundColor: const Color.fromARGB(255, 186, 235, 241),
          appBar: AppBar(
            backgroundColor: Colors.cyan,
            centerTitle: true,
            title: Text(
              "السبحة الإلكترونية",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.start,
            ),
          ),
          body: Center(
            child: Container(
              width: 350,
              height: 600,
              decoration: BoxDecoration(
                  color: Colors.cyan, borderRadius: BorderRadius.circular(25)),
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.all(20),
                    width: 200,
                    height: 100,
                    decoration: BoxDecoration(color: Colors.cyan),
                    child: Column(
                      children: [
                        Text(
                          "سبحان الله",
                          style: TextStyle(
                              fontSize: 30, fontWeight: FontWeight.bold),
                        ),
                        Container(
                          width: 200,
                          height: 50,
                          child: ElevatedButton(
                              onPressed: updatecounter1,
                              child: Text(counter1.toString(),
                                  style: TextStyle(
                                      fontSize: 20, color: Colors.black))),
                        )
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.all(20),
                    width: 200,
                    height: 100,
                    decoration: BoxDecoration(color: Colors.cyan),
                    child: Column(
                      children: [
                        Text(
                          "الحمدلله",
                          style: TextStyle(
                              fontSize: 30, fontWeight: FontWeight.bold),
                        ),
                        Container(
                          width: 200,
                          height: 50,
                          child: ElevatedButton(
                              onPressed: updatecounter2,
                              child: Text(counter2.toString(),
                                  style: TextStyle(
                                      fontSize: 20, color: Colors.black))),
                        )
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.all(20),
                    width: 200,
                    height: 100,
                    decoration: BoxDecoration(color: Colors.cyan),
                    child: Column(
                      children: [
                        Text(
                          "لا اله الا الله ",
                          style: TextStyle(
                              fontSize: 30, fontWeight: FontWeight.bold),
                        ),
                        Container(
                          width: 200,
                          height: 50,
                          child: ElevatedButton(
                              onPressed: updatecounter3,
                              child: Text(
                                counter3.toString(),
                                style: TextStyle(
                                    fontSize: 20, color: Colors.black),
                              )),
                        )
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.all(30),
                    width: 200,
                    height: 100,
                    decoration: BoxDecoration(color: Colors.cyan),
                    child: Column(
                      children: [
                        ElevatedButton(
                            onPressed: initcounter,
                            child: Text(
                              "البدء من جديد",
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black),
                            ))
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
