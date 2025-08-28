import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/pages/send_successful.dart';
import 'package:ui_clone/widgets/home_section.dart';

class WithdrawBankConfirm extends StatelessWidget {
  const WithdrawBankConfirm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        text: "Confirm Details",
        color: Colors.transparent,
      ),
      body: HomeSection(
        child: Column(
          children: [
            Text("Please confirm the details below"),
            SizedBox(height: 36.px),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: Text(
                      "Withdraw",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    "\$50.00",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBox(height: 25),
                  HomeSection(
                    child: Divider(
                      color: Color.fromRGBO(225, 225, 225, 1),
                      thickness: 0.5.px,
                    ),
                  ),
                  SizedBox(height: 20),
                  HomeSection(
                    child: Column(
                      children: [
                        CustomRow(
                          label: "Account",
                          value: "USD Waleet",
                        ),
                        SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 15.0),
                          child: DottedLine(
                            dashColor: Color.fromRGBO(225, 225, 225, 1),
                          ),
                        ),
                        CustomRow(
                          label: "Amount",
                          value: "\$50.00",
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 15.0),
                          child: DottedLine(
                            dashColor: Color.fromRGBO(225, 225, 225, 1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 44),
                child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        BlackTextButton(
                          text: "Confirm",
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return CupertinoAlertDialog(
                                  title: Center(
                                    child: Text(
                                      'Successful',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                  ),
                                  content: Text(
                                    '\$50.00 has been sent to your bank account',
                                    textAlign: TextAlign.center,
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context)
                                            .pushNamedAndRemoveUntil(
                                                '/home',
                                                (Route<dynamic> route) =>
                                                    false);
                                      },
                                      child: const Text(
                                        'OK',
                                        style: TextStyle(
                                            color: Colors.blue,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                        SizedBox(height: 7),
                        BlackTextButton(
                          text: "Cancel",
                          onPressed: () => Navigator.pop(context),
                          color: Colors.white,
                        )
                      ],
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
