import 'package:flutter/material.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/custom_bottom_nav_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class Faq extends StatelessWidget {
  const Faq({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: CustomBottomNavBar(currentPage: 3),
      appBar: CustomAppBar(text: "FAQs", color: Colors.white),
      body: SingleChildScrollView(
        child: HomeSection(
          child: Column(
            children: [
              SizedBox(
                height: 28,
              ),
              Center(
                child: Text(
                  "Frequently Asked \nQuestions (FAQs)",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                ),
              ),
              SizedBox(height: 21),
              TextField(
                decoration: InputDecoration(
                  hintStyle: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: Color.fromRGBO(108, 108, 112, 1)),
                  hintText: 'Search for help',
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(
                      color: Color.fromRGBO(225, 225, 225, 1),
                    ),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                ),
              ),
              SizedBox(height: 35),
              FAQTile(
                  question: "How do I Send money?",
                  answer:
                      "To send money with Moth, you’ll first need to sign up. We’ll ask for your email address, and you’ll create a password. We’ll also need to verify you before you are able to send money. Check what information we need and how long verification takes here."),
              Divider(
                color: Color.fromRGBO(225, 225, 225, 1),
              ),
              FAQTile(
                  question: "Fees for sending money",
                  answer:
                      "To send money with Moth, you’ll first need to sign up. We’ll ask for your email address, and you’ll create a password. We’ll also need to verify you before you are able to send money. Check what information we need and how long verification takes here."),
              Divider(
                color: Color.fromRGBO(225, 225, 225, 1),
              ),
              FAQTile(
                  question: "How can I change my password?",
                  answer:
                      "To send money with Moth, you’ll first need to sign up. We’ll ask for your email address, and you’ll create a password. We’ll also need to verify you before you are able to send money. Check what information we need and how long verification takes here."),
              Divider(
                color: Color.fromRGBO(225, 225, 225, 1),
              ),
              FAQTile(
                  question: "How can I convert money?",
                  answer:
                      "To send money with Moth, you’ll first need to sign up. We’ll ask for your email address, and you’ll create a password. We’ll also need to verify you before you are able to send money. Check what information we need and how long verification takes here."),
              Divider(
                color: Color.fromRGBO(225, 225, 225, 1),
              ),
              FAQTile(
                  question: "Where can I use my Moth card?",
                  answer:
                      "To send money with Moth, you’ll first need to sign up. We’ll ask for your email address, and you’ll create a password. We’ll also need to verify you before you are able to send money. Check what information we need and how long verification takes here."),
              Divider(
                color: Color.fromRGBO(225, 225, 225, 1),
              ),
              FAQTile(
                  question: "How do I make withdrawals on my Moth card?",
                  answer:
                      "To send money with Moth, you’ll first need to sign up. We’ll ask for your email address, and you’ll create a password. We’ll also need to verify you before you are able to send money. Check what information we need and how long verification takes here."),
              Divider(
                color: Color.fromRGBO(225, 225, 225, 1),
              ),
              FAQTile(
                  question: "Where can I use my Moth card?",
                  answer:
                      "To send money with Moth, you’ll first need to sign up. We’ll ask for your email address, and you’ll create a password. We’ll also need to verify you before you are able to send money. Check what information we need and how long verification takes here."),
            ],
          ),
        ),
      ),
    );
  }
}

class FAQTile extends StatelessWidget {
  final String question;
  final String answer;

  const FAQTile({
    super.key,
    required this.question,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(
        question,
      ),
      expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
      childrenPadding: EdgeInsets.zero,
      shape: Border.all(color: Colors.transparent),
      children: <Widget>[
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(answer),
        ),
      ],
    );
  }
}
