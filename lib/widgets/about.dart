import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
   const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("About"),
        backgroundColor: Colors.blueGrey,
      ),
      body:  Center(
        child: Text(
          "Study Mate App\nBuilt with Flutter & Supabase",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}