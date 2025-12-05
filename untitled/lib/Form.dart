import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String text = "";
  String text2 = "";

  TextEditingController _controller = TextEditingController();
  TextEditingController _controller2 = TextEditingController();
  TextEditingController _controller3 = TextEditingController();

  TextEditingController _controller4 = TextEditingController();
  TextEditingController _controller5 = TextEditingController();

  String? name = "";
  String? email = "";
  String? pass = "";

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> setinfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", _controller.text);
    await prefs.setString("password", _controller2.text);
    await prefs.setString("email", _controller3.text);
  }

  Future<void> getinfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? name = await prefs.getString("username");
    String? pass = await prefs.getString(
      "password",
    );
    String? email = await prefs.getString(
      "email",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Form(
              key: formKey,
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    child: TextFormField(
                      style: TextStyle(
                          color: Color.fromARGB(255, 89, 112, 6),
                          fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.person),
                        prefixIconColor: Color.fromARGB(255, 89, 112, 6),
                        fillColor: const Color.fromARGB(255, 231, 236, 213),
                        filled: true,
                        hintText: "Enter Username",
                        hintStyle: TextStyle(
                          color: Color.fromARGB(255, 89, 112, 6),
                          fontWeight: FontWeight.bold,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 152, 189, 19),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 152, 189, 19),
                          ),
                        ),
                      ),
                      controller: _controller,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "الرجاء إدخال اسم المستخدم";
                        }
                        return null;
                      },
                    ),
                  ),
                  Container(
                      padding: EdgeInsets.all(10),
                      child: TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'الرجاء إدخال البريد الإلكتروني';
                          }

                          // Regex للتحقق من صحة الإيميل
                          final emailRegex =
                              RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

                          if (!emailRegex.hasMatch(value)) {
                            return 'البريد الإلكتروني غير صالح';
                          }

                          return null; // valid
                        },
                        controller: _controller3,
                      )),
                  Container(
                    padding: EdgeInsets.all(10),
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      style: TextStyle(
                          color: Color.fromARGB(255, 89, 112, 6),
                          fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.lock),
                        prefixIconColor: Color.fromARGB(255, 89, 112, 6),
                        fillColor: const Color.fromARGB(255, 231, 236, 213),
                        filled: true,
                        hintText: "Enter Password",
                        hintStyle: TextStyle(
                          color: Color.fromARGB(255, 89, 112, 6),
                          fontWeight: FontWeight.bold,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 152, 189, 19),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 152, 189, 19),
                          ),
                        ),
                      ),
                      controller: _controller2,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "الرجاء إدخال كلمة المرور";
                        }
                        if (value.length != 4) {
                          return "يجب أن تكون كلمة المرور 4 أرقام";
                        }
                        if (!RegExp(r'^[0-9]{4}$').hasMatch(value)) {
                          return "كلمة المرور يجب أن تحتوي على أرقام فقط";
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(164, 73, 151, 42),
                foregroundColor: Colors.white,
                textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                padding: EdgeInsets.symmetric(horizontal: 100, vertical: 15),
              ),
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  await setinfo();
                }
              },
              child: const Text("set"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(164, 73, 151, 42),
                foregroundColor: Colors.white,
                textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                padding: EdgeInsets.symmetric(horizontal: 100, vertical: 15),
              ),
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  await getinfo();
                }
              },
              child: const Text("get"),
            ),
            Text(name!),
            Text(email!),
            Text(pass!),
            TextField(
              controller: _controller4,
            ),
            TextField(
              controller: _controller5,
              onSubmitted: (value) {
                setState(() {
                  _controller4.text = _controller5.text;
                  text2 = _controller4.text;
                });
              },
              onChanged: (value) {
                setState(() {
                  text = _controller5.text;
                });
              },
            ),
            Text(text),
            Text(text2)
          ],
        ),
      ),
    );
  }
}
