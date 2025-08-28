import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/custom_bottom_nav_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class SendMoney extends StatelessWidget {
  const SendMoney({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNavBar(currentPage: 0),
      appBar: CustomAppBar(text: "Send Money", color: Colors.transparent),
      body: HomeSection(
        child: Column(
          children: [
            SizedBox(
              height: 25,
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/bank_transfer'),
              child: ListTile(
                contentPadding: EdgeInsets.only(left: 10.px),
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.px),
                ),
                title: Row(
                  children: [
                    Image.asset(
                      "assets/icons/bank_transfer.png",
                      width: 65.px,
                      height: 65.px,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 15.px),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Bank Transfer",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            "Send by transfer to a bank account",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    color: Color.fromRGBO(108, 108, 112, 1)),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.px),
            GestureDetector(
              onTap: () => Navigator.of(context).pushNamed('/moth_users'),
              child: ListTile(
                contentPadding: EdgeInsets.only(left: 10.px),
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.px),
                ),
                title: Row(
                  children: [
                    Image.asset(
                      "assets/icons/moth_tag.png",
                      width: 65.px,
                      height: 65.px,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 15.px),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Moth Tag",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            "Send money to another Moth user",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    color: Color.fromRGBO(108, 108, 112, 1)),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
