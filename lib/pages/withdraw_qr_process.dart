import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class WithdrawQrProcess extends StatelessWidget {
  const WithdrawQrProcess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        popIcon: false,
        text: "Process-Withdraw",
        color: Colors.transparent,
      ),
      body: HomeSection(
        child: Column(
          children: [
            SizedBox(height: 39),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(13)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 30),
                child: Column(
                  children: [
                    Image.asset("assets/icons/tick.png"),
                    SizedBox(height: 10),
                    Text(
                      "\$50.00",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Withdrawal Successful",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    SizedBox(height: 10),
                    Image.asset("assets/images/QR_Code_Example 1.png")
                  ],
                ),
              ),
            ),
            SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(13)),
              width: double.infinity,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 30, horizontal: 14.5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Reference No.",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: Color.fromRGBO(108, 108, 112, 1)),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "MO_BA-2375590686959-47484929",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: DottedLine(
                        lineThickness: 0.5,
                        dashColor: Color.fromRGBO(225, 225, 225, 1),
                      ),
                    ),
                    Text(
                      "Please present this code to the ATM to continue with your transaction",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: Color.fromRGBO(108, 108, 112, 1)),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: HomeSection(
          child: BlackTextButton(
            text: "Back to Home",
            goBackHome: true,
            onPressed: () {},
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
