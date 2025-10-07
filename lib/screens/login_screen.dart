import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:untitled4/screens/home_screen.dart';
import 'package:untitled4/screens/signup_screen.dart';
import '../const/api_const.dart';
import '../core/const/png.dart';
import '../core/utils/shared_preferences_helper.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  bool isPassword = true;
  bool? isChecked = false;
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future<void> login({required String phone, required String password}) async {
    print(login);
    print(ApiConst.login);

    try {
      print(login);
      print(ApiConst.login);
      final body = {"phone": phone, "password": password};

      var response = await http.post(
        Uri.parse(ApiConst.login),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );
            print(response.statusCode);
            print(response.body);
      if (response.statusCode == 200) {
        var result = jsonDecode(response.body);
        String token = result ['access_token'];
        String useer_id = result ['user']['id'];

        String user_username = result ['user']['username'];

        String useer_email = result ['user']['email'];

        String useer_phone = result ['user']['phone'];
        String useer_role = result ['user']['role'];

        print("token is heba arabiyar: $token");
        SharedPreferencesHelper.saveString("token", token);
        SharedPreferencesHelper.saveString("user_username", user_username);
        SharedPreferencesHelper.saveString("useer_email", useer_email);
        SharedPreferencesHelper.saveString("useer_phone", useer_phone);
        SharedPreferencesHelper.saveString("useer_role", useer_role);

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));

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
        title: const Text('Login'),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                PNGs.logo,
                width: width * 1,
                height: height * 0.3,
                fit: BoxFit.cover,
              ),
              SizedBox(height: height * 0.02),
              Text(
                "welcome back !",
                style: TextStyle(color: Colors.amber, fontSize: 25),
              ),
              SizedBox(height: height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: phoneController,
                  decoration: InputDecoration(
                    label: Text("Email"),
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
                  obscureText: isPassword,
                  controller: passwordController,
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isPassword = !isPassword;
                        });
                      },
                      icon: Icon(isPassword ? Icons.visibility : Icons.abc),
                    ),
                    label: Text("Password"),
                    hintText: "please enter your password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.04),
              Row(
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (value) async {
                      setState(() {
                        isChecked = value;
                      });
                      await SharedPreferencesHelper.saveBool(
                        "remember",
                        isChecked!,
                      );
                      bool isChecked2 =
                          await SharedPreferencesHelper.getBool("remember") ??
                          false;
                      print(isChecked2);
                    },
                  ),
                  Text("remember me"),
                ],
              ),
              InkWell(
                onTap: () async {
                  // print("login");
                  // print("email is : ${emailController.text}");
                  // print("password is : ${passwordController.text}");
                  // await SharedPreferencesHelper.saveString("token", "qwerty");
                  // String? token = await SharedPreferencesHelper.getString(
                  //   "token",
                  // );
                  // print("token is : ${token}");
                  // await SharedPreferencesHelper.removeString("token");
                  // String? token2 = await SharedPreferencesHelper.getString(
                  //   "token",
                  // );
                  // print("token is : ${token2}");
                  // // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));


                  if (phoneController.text.isNotEmpty &&
                      passwordController.text.isNotEmpty) {
                    await login(
                      phone: phoneController.text,
                      password: passwordController.text,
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
                  child: Center(child: Text("login")),
                ),
              ),
              SizedBox(height: height * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("don't have an account ?"),
                  TextButton(
                    onPressed: () {
                      print("sign up");
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SignupScreen()),
                      );
                    },
                    child: Text("sign up"),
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
