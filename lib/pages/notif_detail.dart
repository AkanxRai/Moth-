import 'package:flutter/material.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class NotifDetail extends StatelessWidget {
  const NotifDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(text: "Notification", color: Colors.transparent),
      body: HomeSection(
        child: Column(
          children: [
            SizedBox(height: 39),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(13)),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "July 06 at 8:00pm",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(108, 108, 112, 1)),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Moth Finance",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Mastercard funding is back online. You can now carry out any transaction using your Moth finance debit cards.",
                      style: Theme.of(context).textTheme.bodySmall,
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 44),
                  child: BlackTextButton(
                      text: "Go Back", onPressed: () => Navigator.pop(context)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
