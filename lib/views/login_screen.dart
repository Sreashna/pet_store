import 'package:flutter/material.dart';
import 'package:pet_store/views/home_screen.dart';
import 'package:pet_store/views/main_screen.dart';
import 'package:pet_store/views/splash_screen.dart';
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen()));
        }, child: Text(
          "Go Forward"
        )),
      ),
    );
  }
}
