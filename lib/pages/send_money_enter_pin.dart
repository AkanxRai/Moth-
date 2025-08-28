import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/custom_cupertino_alert_dialog.dart';
import 'package:ui_clone/providers/pin_provider.dart';
import 'package:ui_clone/widgets/home_section.dart';

class EnterPin extends ConsumerWidget {
  const EnterPin({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TextEditingController pinController = TextEditingController();

    String enteredPin = '';
    final pin = ref.watch(pinProvider);
    return Scaffold(
      appBar: CustomAppBar(text: "Enter Pin", color: Colors.transparent),
      body: Column(
        children: [
          SizedBox(
            height: 45,
          ),
          Text(
            "Enter your Moth Pin to complete transaction",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(
            height: 50,
          ),
          HomeSection(
            child: Pinput(
              length: 4,
              obscuringCharacter: "*",
              obscureText: true,
              controller: pinController,
              separatorBuilder: (index) => SizedBox(width: 17.0),
              defaultPinTheme: PinTheme(
                width: 65,
                height: 67,
                textStyle:
                    TextStyle(fontSize: 20.54, fontWeight: FontWeight.w700),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: Color.fromRGBO(108, 108, 112, 1), width: 0.5),
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              focusedPinTheme: PinTheme(
                width: 65,
                height: 67,
                textStyle:
                    TextStyle(fontSize: 20.54, fontWeight: FontWeight.w700),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 0.5),
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              submittedPinTheme: PinTheme(
                width: 65,
                height: 67,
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
          ),
        ],
      ),
      floatingActionButton: HomeSection(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BlackTextButton(
              text: "Log In",
              onPressed: () {
                enteredPin = pinController.text;
                enteredPin == pin
                    ? Navigator.pushNamed(context, "/send_successful")
                    : showDialog(
                        context: context,
                        builder: (context) {
                          return CustomCupertinoAlertDialog(
                              title: "Log in failed",
                              content: "Wrong Pin Entered",
                              onPressed: () => Navigator.pop(context));
                        },
                      );
                print(pin);
              },
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
