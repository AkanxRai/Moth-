import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_cupertino_alert_dialog.dart';
import 'package:ui_clone/widgets/home_section.dart';

class VerifyEmail extends StatelessWidget {
  const VerifyEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back_ios_new_rounded),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 49,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            SizedBox(width: 7),
            Container(
              width: 49,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            SizedBox(width: 7),
            Container(
              width: 49,
              height: 5,
              decoration: BoxDecoration(
                color: Color.fromRGBO(238, 221, 252, 1),
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        actions: [Padding(padding: EdgeInsets.all(30))],
      ),
      body: SingleChildScrollView(
        child: HomeSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 21,
              ),
              Text(
                "Verify your email",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontSize: 24),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Please enter the OTP sent to your email",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 10, color: Color.fromRGBO(108, 108, 112, 1)),
              ),
              SizedBox(
                height: 21,
              ),
              Pinput(
                length: 6,
                obscuringCharacter: "*",
                obscureText: true,
                // controller: _pinController,
                separatorBuilder: (index) => SizedBox(width: 12.5),
                defaultPinTheme: PinTheme(
                  width: 48,
                  height: 50,
                  textStyle:
                      TextStyle(fontSize: 20.54, fontWeight: FontWeight.w700),
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: Color.fromRGBO(108, 108, 112, 1), width: 0.5),
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: 48,
                  height: 50,
                  textStyle:
                      TextStyle(fontSize: 20.54, fontWeight: FontWeight.w700),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 0.5),
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
                submittedPinTheme: PinTheme(
                  width: 48,
                  height: 50,
                  textStyle:
                      TextStyle(fontSize: 20.54, fontWeight: FontWeight.w700),
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: Color.fromRGBO(108, 108, 112, 1), width: 0.5),
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
                showCursor: false,
              ),
              SizedBox(height: 35),
            ],
          ),
        ),
      ),
      floatingActionButton: HomeSection(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BlackTextButton(
                text: "Verify Account",
                onPressed: () {
                  Navigator.pushNamed(context, '/create_account_finish');
                }),
            SizedBox(height: 10),
            BlackTextButton(
              text: "Resend Code",
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) => CustomCupertinoAlertDialog(
                    title: "Not Registered",
                    content: "Provide the necessary details.",
                    onPressed: () => Navigator.pop(context),
                  ),
                );
              },
              color: Colors.white,
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
