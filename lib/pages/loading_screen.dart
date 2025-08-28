import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: () => Navigator.pushNamed(context, "/splash_screen"),
        child: Center(
          child: Image.asset("assets/images/moth_load.png"),
        ),
      ),
    );
  }
}
