import 'package:flutter/material.dart';

class Fluttertasks extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return Directionality(textDirection: TextDirection.ltr, child: child!);
      },
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "CV",
            style: TextStyle(
                color: const Color.fromARGB(255, 71, 127, 173),
                fontSize: 30,
                fontWeight: FontWeight.bold),
          ),
        ),
        body: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Container(
            padding: EdgeInsets.all(20),
            decoration:
                BoxDecoration(color: const Color.fromARGB(255, 71, 127, 173)),
            width: double.infinity,
            child: Column(
              children: [
                CircleAvatar(
                  backgroundImage: Image.asset('image/hand.png').image,
                  //backgroundColor: Colors.white,
                  radius: 50,
                ),
                Divider(),
                Text(
                  "My name is Faten",
                  style: TextStyle(
                      color: const Color.fromARGB(255, 238, 224, 224),
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                Divider(),
                Text("Developer",
                    style: TextStyle(
                        color: const Color.fromARGB(255, 238, 224, 224),
                        fontSize: 20,
                        fontWeight: FontWeight.bold))
              ],
            ),
          ),
          Divider(),
          Container(
            decoration:
                BoxDecoration(color: const Color.fromARGB(255, 184, 218, 247)),
            padding: EdgeInsets.all(5),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Email",
                        style: TextStyle(
                            color: const Color.fromARGB(255, 71, 127, 173),
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    Text("Faten2003@gmail.com",
                        style: TextStyle(
                            color: const Color.fromARGB(255, 71, 127, 173),
                            fontSize: 15,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Phone",
                        style: TextStyle(
                            color: const Color.fromARGB(255, 71, 127, 173),
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    Text("777777777",
                        style: TextStyle(
                            color: const Color.fromARGB(255, 71, 127, 173),
                            fontSize: 15,
                            fontWeight: FontWeight.bold)),
                  ],
                )
              ],
            ),
          ),
          Divider(),
          Container(
            width: double.infinity,
            decoration:
                BoxDecoration(color: const Color.fromARGB(255, 71, 127, 173)),
            child: Column(
              children: [
                Text(
                  "skils",
                  style: TextStyle(
                      color: const Color.fromARGB(255, 238, 224, 224),
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Divider(),
          Container(
            padding: EdgeInsets.all(5),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("1-drawer",
                    style: TextStyle(
                        color: const Color.fromARGB(255, 71, 127, 173),
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                Text("2-Disgen",
                    style: TextStyle(
                        color: const Color.fromARGB(255, 71, 127, 173),
                        fontSize: 20,
                        fontWeight: FontWeight.bold))
              ],
            ),
          ),
          Divider(),
          Container(
            width: double.infinity,
            decoration:
                BoxDecoration(color: const Color.fromARGB(255, 71, 127, 173)),
            child: Column(
              children: [
                Text("Scholarliness Qualification",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: const Color.fromARGB(255, 238, 224, 224),
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Divider(),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "1-Diplomatic in English",
                  style: TextStyle(
                      color: const Color.fromARGB(255, 71, 127, 173),
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                Text("2-Diplomatic in Disgner",
                    style: TextStyle(
                        color: const Color.fromARGB(255, 71, 127, 173),
                        fontSize: 20,
                        fontWeight: FontWeight.bold))
              ],
            ),
          ),
          Divider(),
          Container(
            width: double.infinity,
            decoration:
                BoxDecoration(color: const Color.fromARGB(255, 71, 127, 173)),
            child: Column(
              children: [
                Text("Practicability Qualification",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: const Color.fromARGB(255, 238, 224, 224),
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Divider(),
          Container(
            padding: EdgeInsets.all(5),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("1-Tained in nomw company",
                    style: TextStyle(
                        color: const Color.fromARGB(255, 71, 127, 173),
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                Text("2-Disgener for group",
                    style: TextStyle(
                        color: const Color.fromARGB(255, 71, 127, 173),
                        fontSize: 20,
                        fontWeight: FontWeight.bold))
              ],
            ),
          )
        ]),
      ),
    );
  }
}
