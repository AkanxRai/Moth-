import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class UserSendMoneyConfirmation extends StatelessWidget {
  const UserSendMoneyConfirmation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          CustomAppBar(text: "Confirm Transaction", color: Colors.transparent),
      body: HomeSection(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 44,
            ),
            Text(
              "Send \$500.000",
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 49),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Sender Name",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: Color.fromRGBO(108, 108, 112, 1)),
                ),
                Text(
                  "@Amara Ayana",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 14.px),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Divider(),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Amount",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: Color.fromRGBO(108, 108, 112, 1)),
                ),
                Text(
                  "\$500",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 14.px),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Divider(),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 44),
                child: Align(
                    alignment: AlignmentDirectional.bottomStart,
                    child: BlackTextButton(
                        text: "Confirm",
                        onPressed: () =>
                            Navigator.pushNamed(context, '/enter_pin'))),
              ),
            )
          ],
        ),
      ),
    );
  }
}
