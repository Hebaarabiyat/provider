import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:untitled4/screens/login_screen.dart';

import '../const/api_const.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  // TextEditingController nameController = TextEditingController();
  // TextEditingController emailController = TextEditingController();
  // TextEditingController passwordController = TextEditingController();
  // TextEditingController confirmPasswordController = TextEditingController();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> signUp({
    required String username,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      var body = {
        "username": username,
        "email": email,
        "phone": phone,
        "password": password,
      };

      var response = await http.post(
        Uri.parse(ApiConst.Register),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        // نجح الطلب
        print("Response: ${response.body}");
      } else {
        // فشل الطلب
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text('signup'),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.network(
                "https://tse2.mm.bing.net/th/id/OIP.cf9DpeqXVSPyqTrd8V9YNQHaDt?cb=thfvnext&rs=1&pid=ImgDetMain&o=7&rm=3",
                width: width * 1,
                height: height * 0.3,
                fit: BoxFit.cover,
              ),
              SizedBox(height: height * 0.02),
              Text(
                "welcome to our app!",
                style: TextStyle(color: Colors.amber, fontSize: 25),
              ),
              SizedBox(height: height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    label: Text("name"),
                    hintText: "please enter your name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    label: Text("email"),
                    hintText: "please enter your email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: phoneController,
                  decoration: InputDecoration(
                    label: Text("password"),
                    hintText: "please enter your password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller:passwordController ,
                  decoration: InputDecoration(
                    label: Text("confirm Password"),
                    hintText: "please enter your password again",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.04),
              InkWell(
                onTap: () async {
                  // print("login");
                  // print("name is : ${nameController.text}");
                  // print("email is : ${emailController.text}");
                  // print("password is : ${passwordController.text}");
                  // print(
                  //   "confirm password is : ${confirmPasswordController.text}",
                  // );

                  if (nameController.text.isNotEmpty &&
                      emailController.text.isNotEmpty &&
                      phoneController.text.isNotEmpty &&
                      passwordController.text.isNotEmpty) {
                    await signUp(
                      username: nameController.text,
                      email: emailController.text,
                      phone: phoneController.text,
                      password: passwordController.text,
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("الرجاء ملء جميع الحقول")),
                    );
                  }
                },
                child: Container(
                  height: height * 0.05,
                  width: width * 0.44,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(child: Text("signup")),
                ),
              ),
              SizedBox(height: height * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("already have an account ?"),
                  TextButton(
                    onPressed: () {
                      print("login");
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text("login "),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
