import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/custom_text_form_field.dart';
import 'package:ui_clone/pages/home_page.dart';
import 'package:ui_clone/widgets/home_section.dart';

class SignIn extends StatefulWidget {
  static route() => MaterialPageRoute(
        builder: (context) => const SignIn(),
      );
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> loginUserWithEmailAndPassword() async {
    try {
      final userCredentials = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
              email: emailController.text.trim(),
              password: passwordController.text.trim());
      print(userCredentials);

      if (userCredentials.user != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      }
    } on FirebaseAuthException catch (e) {
      print(e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        text: "",
        color: Colors.white,
        push: true,
      ),
      body: HomeSection(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(
              "Welcome back",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 24,
                  ),
            ),
            SizedBox(height: 20),
            Text(
              "Email Address",
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w500),
            ),
            CustomTextFormField(
              hintText: "Enter email address",
              controller: emailController,
            ),
            SizedBox(height: 20),
            Text(
              "Password",
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w500),
            ),
            CustomTextFormField(
                hintText: "Enter your Password",
                controller: passwordController),
            SizedBox(height: 15),
            TextButton(
                style: ButtonStyle(
                    padding: WidgetStatePropertyAll(EdgeInsets.zero)),
                onPressed: () {},
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(color: Colors.blue),
                ))
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BlackTextButton(
              text: "Log in",
              onPressed: () async {
                await loginUserWithEmailAndPassword();
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Are you a new user?"),
                TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/create_account');
                    },
                    child: Text(
                      "Create your account",
                      style: TextStyle(color: Colors.blue),
                    ))
              ],
            )
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
