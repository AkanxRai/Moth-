import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/providers/wallet_money_provider.dart';
import 'package:ui_clone/widgets/custom_bottom_nav_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:ui_clone/widgets/recent_transactions.dart';

class CardsCreateContinue extends ConsumerStatefulWidget {
  const CardsCreateContinue({super.key});

  @override
  ConsumerState<CardsCreateContinue> createState() =>
      _CardsCreateContinueState();
}

class _CardsCreateContinueState extends ConsumerState<CardsCreateContinue> {
  final Map<int, Widget> cards = const <int, Widget>{
    0: Text("Moth virtual Card"),
    1: Text("Debit/Credit Card"),
  };
  int currentValue = 0;
  bool balanceVisible = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(text: "Cards", color: Colors.transparent),
      bottomNavigationBar: CustomBottomNavBar(currentPage: 2),
      body: SingleChildScrollView(
        child: HomeSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                // height: 28,

                child: CupertinoSlidingSegmentedControl(
                  children: cards,
                  onValueChanged: (int? newValue) {
                    setState(
                      () {
                        currentValue = newValue ?? 0;
                      },
                    );
                  },
                  groupValue: currentValue,
                ),
              ),
              SizedBox(height: 21),
              SizedBox(
                width: double.maxFinite,
                child: Image.asset(
                  "assets/images/created_card.png",
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Show Card Details",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 25),
              Material(
                elevation: 1,
                borderRadius: BorderRadius.circular(13),
                color: Colors.white,
                child: Column(
                  children: [
                    SizedBox(
                      child: Padding(
                        padding:
                            const EdgeInsets.only(left: 12, right: 10, top: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              style: ButtonStyle(
                                minimumSize:
                                    WidgetStatePropertyAll(Size(64, 36)),
                                backgroundColor: WidgetStatePropertyAll(
                                    Color.fromRGBO(242, 240, 224, 1)),
                                foregroundColor: WidgetStatePropertyAll(
                                  Colors.black,
                                ),
                              ),
                              onPressed: () {
                                Navigator.pushNamed(context, '/withdraw_home');
                              },
                              child: Text("Withdraw -"),
                            ),
                            TextButton(
                              style: ButtonStyle(
                                minimumSize:
                                    WidgetStatePropertyAll(Size(64, 25)),
                                backgroundColor: WidgetStatePropertyAll(
                                    Color.fromRGBO(0, 122, 255, 1)),
                                foregroundColor: WidgetStatePropertyAll(
                                  Colors.white,
                                ),
                              ),
                              onPressed: () {
                                Navigator.pushNamed(context, '/fund_wallet');
                              },
                              child: Text("Top +"),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Center(
                      child: Column(
                        children: [
                          Text(
                            "Current Balance",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                ref.watch(walletCurrencySymbolProvider),
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 40,
                                ),
                              ),
                              Text(
                                balanceVisible
                                    ? ref
                                        .watch(walletMoneyProvider(
                                            ref.watch(walletCurrencyProvider)))
                                        .toString()
                                    : "******",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 40,
                                ),
                              ),
                              IconButton(
                                icon: Icon(balanceVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off),
                                color: Colors.black,
                                onPressed: () {
                                  setState(() {
                                    balanceVisible = !balanceVisible;
                                  });
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: 26),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 25),
              RecentTransactions()
            ],
          ),
        ),
      ),
    );
  }
}
