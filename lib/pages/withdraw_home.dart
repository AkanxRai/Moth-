import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class WithdrawHome extends StatelessWidget {
  const WithdrawHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(text: "Withdraw Funds", color: Colors.transparent),
      body: HomeSection(
        child: Column(
          children: [
            SizedBox(
              height: 25,
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/withdraw_bank'),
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
                            "Via Bank Account",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            "Withdraw directly to your bank account",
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
              onTap: () => Navigator.of(context).pushNamed('/withdraw_qr'),
              child: ListTile(
                contentPadding: EdgeInsets.only(left: 10.px),
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.px),
                ),
                title: Row(
                  children: [
                    Image.asset(
                      "assets/icons/qr_code.png",
                      width: 65.px,
                      height: 65.px,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 15.px),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Via QR Code",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            "Generate a code for cardless withdrawal",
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
