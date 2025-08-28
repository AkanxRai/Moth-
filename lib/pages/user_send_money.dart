import 'package:flutter/material.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/custom_text_form_field.dart';
import 'package:ui_clone/widgets/home_section.dart';

class UserSendMoney extends StatelessWidget {
  const UserSendMoney({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
          height: 45, text: "Send to @AmaraAyana", color: Colors.transparent),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text("Wallet Balance \$50,344.00"),
            HomeSection(
              child: Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 39),
                    Text(
                      "Enter Amount",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    CustomTextFormField(hintText: "Enter amount"),
                    SizedBox(height: 20),
                    Text(
                      "Reason for Payment",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    CustomTextFormField(hintText: "Enter Note"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: HomeSection(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BlackTextButton(
              text: "Send Money",
              onPressed: () =>
                  Navigator.pushNamed(context, '/user_send_money_confirmation'),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
