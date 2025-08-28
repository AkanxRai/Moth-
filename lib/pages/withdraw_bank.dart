import 'package:flutter/material.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/country_wallets.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/custom_text_form_field.dart';
import 'package:ui_clone/models/withdraw_wallets_list.dart';
import 'package:ui_clone/widgets/home_section.dart';

class WithdrawBank extends StatefulWidget {
  const WithdrawBank({super.key});

  @override
  State<WithdrawBank> createState() => _WithdrawBankState();
}

class _WithdrawBankState extends State<WithdrawBank> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(text: "Withdraw Funds", color: Colors.transparent),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HomeSection(
              child: Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 39),
                    Text("Select a Bank"),
                    SizedBox(height: 8),
                    // ListTile(
                    //   contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    //   leading: Image.asset(
                    //     'assets/images/usa.png',
                    //     width: 25,
                    //   ),
                    //   title: Text(
                    //     "USA Wallet",
                    //     style: Theme.of(context).textTheme.bodySmall,
                    //   ),
                    //   trailing: Icon(
                    //     Icons.keyboard_arrow_down_rounded,
                    //   ),
                    //   shape: RoundedRectangleBorder(
                    //     side: BorderSide(
                    //       color: Color.fromARGB(255, 225, 225, 225),
                    //     ),
                    //     borderRadius: BorderRadius.circular(8.px),
                    //   ),
                    // ),
                    CountryWallets(walletOptions: walletOptions,),
                    SizedBox(height: 20),
                    Text(
                      "Amount",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    CustomTextFormField(hintText: "\$ 50.00"),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: HomeSection(
          child: BlackTextButton(
            text: "Continue",
            onPressed: () =>
                Navigator.pushNamed(context, '/withdraw_bank_confirm'),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
