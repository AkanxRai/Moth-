import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/custom_cupertino_alert_dialog.dart';
import 'package:ui_clone/pages/home_page.dart';
import 'package:ui_clone/providers/pin_provider.dart';

import 'package:ui_clone/widgets/home_section.dart';
import 'package:ui_clone/widgets/number_pad_keyboard.dart';

class EnterMothPin extends ConsumerStatefulWidget {
  const EnterMothPin({super.key});

  @override
  ConsumerState<EnterMothPin> createState() => _EnterMothPinState();
}

class _EnterMothPinState extends ConsumerState<EnterMothPin> {
  final TextEditingController _pinController = TextEditingController();

  String get enteredPin => _pinController.text;
  void _addDigit(int digit) {
    if (_pinController.text.length < 4) {
      setState(() {
        _pinController.text += digit.toString();
      });
    }
  }

  void _backspace() {
    if (_pinController.text.isNotEmpty) {
      setState(() {
        _pinController.text =
            _pinController.text.substring(0, _pinController.text.length - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final String pin = ref.watch(pinProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(text: "", color: Colors.white),
      body: SingleChildScrollView(
        child: HomeSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 21,
              ),
              Text(
                "Enter Your Moth Pin",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontSize: 24),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Enter your 4-Digit Code to Login to your account",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 10, color: Color.fromRGBO(108, 108, 112, 1)),
              ),
              SizedBox(
                height: 21,
              ),
              Pinput(
                length: 4,
                obscuringCharacter: "*",
                obscureText: true,
                controller: _pinController,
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
              SizedBox(height: 35),
            ],
          ),
        ),
      ),
      floatingActionButton: HomeSection(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            NumberPadKeyboard(
              addDigit: _addDigit,
              backspace: _backspace,
            ),
            BlackTextButton(
              text: "Log In",
              onPressed: () {
                print(pin);
                print(enteredPin);
                enteredPin == pin
                    ? Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => HomePage(),
                        ),
                      )
                    : showDialog(
                        context: context,
                        builder: (context) {
                          return CustomCupertinoAlertDialog(
                              title: "Log in failed",
                              content: "Wrong Pin Entered",
                              onPressed: () => Navigator.pop(context));
                        });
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
