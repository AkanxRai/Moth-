import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/custom_cupertino_alert_dialog.dart';
import 'package:ui_clone/providers/pin_provider.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:ui_clone/widgets/number_pad_keyboard.dart';

class CreateMothPin extends ConsumerStatefulWidget {
  const CreateMothPin({super.key});

  @override
  _CreateMothPinState createState() => _CreateMothPinState();
}

class _CreateMothPinState extends ConsumerState<CreateMothPin> {
  final TextEditingController _pinController = TextEditingController();

  String get pin => _pinController.text;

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

  Future<void> uploadPin(String pin) async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) {
        throw Exception("User not authenticated");
      }

      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'pin': pin,
      }, SetOptions(merge: true));
      print("Pin uploaded successfully.");
    } catch (e) {
      print("Error uploading pin: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(text: "", color: Colors.white),
      body: SingleChildScrollView(
        child: HomeSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 21),
              Text(
                "Create Your Moth Pin",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontSize: 24),
              ),
              SizedBox(height: 10),
              Text(
                "Enter a 4-Digit Code you won't forget",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 10, color: Color.fromRGBO(108, 108, 112, 1)),
              ),
              SizedBox(height: 21),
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
              text: "Continue",
              onPressed: () async {
                if (pin.length == 4) {
                  ref.read(pinProvider.notifier).state = pin;
                  await uploadPin(pin);
                  Navigator.pushNamed(context, '/enter_moth_pin');
                } else {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return CustomCupertinoAlertDialog(
                            title: "Pin Creation Failed",
                            content: "Pin length should be 4",
                            onPressed: () => Navigator.pop(context));
                      });
                }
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
