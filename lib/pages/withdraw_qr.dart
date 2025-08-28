import 'package:flutter/material.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/country_wallets.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/custom_text_form_field.dart';
import 'package:ui_clone/models/withdraw_wallets_list.dart';
import 'package:ui_clone/widgets/home_section.dart';

class WithdrawQr extends StatelessWidget {
  const WithdrawQr({super.key});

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
                    Text(
                      "Withdraw from",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    SizedBox(height: 8),
                    CountryWallets(walletOptions: walletOptions),
                    SizedBox(height: 20),
                    Text(
                      "Amount",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    CustomTextFormField(
                      hintText: "\$ 50.00",
                      keyboardType: TextInputType.number,
                    ),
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
                Navigator.pushNamed(context, '/withdraw_qr_confirm'),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
