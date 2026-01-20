import 'package:flutter/material.dart';
import 'package:self_study_mate/auth/login_page.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Navigate to Login after 2 seconds
    Future.delayed( Duration(seconds:4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) =>  LoginPage()),
      );
    });

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/gimage.png',
              height: 200,
            ),
             SizedBox(height: 30),
             Text(
              "Welcome To Study Mate App",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
             SizedBox(height: 20),
             CircularProgressIndicator(
              color: Colors.tealAccent,
            ),
          ],
        ),
      ),
    );
  }
}
