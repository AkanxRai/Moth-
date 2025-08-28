import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/providers/fund_wallet_provider.dart';

class ConfirmTransaction extends ConsumerWidget {
  const ConfirmTransaction({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fundWalletState = ref.watch(fundWalletProvider);

    return Scaffold(
      appBar: CustomAppBar(
        text: "Confirm Transaction",
        color: Colors.transparent,
      ),
      body: HomeSection(
        child: Column(
          children: [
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
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "${fundWalletState.selectedCurrencyBalance.currencyCode} Balance Deposit",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  Text(
                    "${fundWalletState.selectedCurrencyBalance.currencyCode} ${fundWalletState.balanceTopUp}",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBox(height: 25),
                  HomeSection(
                    child: Divider(
                      color: const Color.fromRGBO(225, 225, 225, 1),
                      thickness: 0.5.px,
                    ),
                  ),
                  Column(
                    children: [
                      ListTile(
                        leading: Text(
                          "Amount to pay",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        trailing: Text(
                          "${fundWalletState.selectedCurrencyAmount.currencyCode} ${fundWalletState.amountTopUp}",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      HomeSection(
                        child: DottedLine(
                          dashColor: const Color.fromRGBO(225, 225, 225, 1),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      ListTile(
                        leading: Text(
                          "Transaction fee",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        trailing: Text(
                          "\$0.00",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      HomeSection(
                        child: DottedLine(
                          dashColor: const Color.fromRGBO(225, 225, 225, 1),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      ListTile(
                        leading: Text(
                          "Amount you will receive",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        trailing: Text(
                          "${fundWalletState.selectedCurrencyAmount.currencyCode} ${fundWalletState.amountTopUp}",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      HomeSection(
                        child: DottedLine(
                          dashColor: const Color.fromRGBO(225, 225, 225, 1),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      ListTile(
                        leading: Text(
                          "Payment Method",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        trailing: Text(
                          fundWalletState.paymentMethod.isNotEmpty
                              ? fundWalletState.paymentMethod
                              : "Bank Transfer",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 15.0),
                        child: HomeSection(
                          child: DottedLine(
                            dashColor: const Color.fromRGBO(225, 225, 225, 1),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.08),
            BlackTextButton(
              text: "Make Payment",
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return CupertinoAlertDialog(
                      title: Center(
                        child: Text(
                          'Successful',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      content: Text(
                        "${fundWalletState.selectedCurrencyBalance.currencyCode} ${fundWalletState.balanceTopUp} has been added \nto your ${fundWalletState.selectedCurrencyBalance.currencyCode} wallet",
                        textAlign: TextAlign.center,
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pushNamedAndRemoveUntil(
                                '/home', (Route<dynamic> route) => false);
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
            )
          ],
        ),
      ),
    );
  }
}
