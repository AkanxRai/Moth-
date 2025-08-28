import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/country_bottom_sheet_menu.dart';
import 'package:ui_clone/models/currency_options.dart';
import 'package:ui_clone/widgets/bank_options.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:ui_clone/providers/fund_wallet_provider.dart';

class FundWallet extends ConsumerStatefulWidget {
  const FundWallet({Key? key}) : super(key: key);

  @override
  ConsumerState<FundWallet> createState() => _FundWalletState();
}

class _FundWalletState extends ConsumerState<FundWallet> {
  late CurrencyOption selectedCurrencyAmount;
  late CurrencyOption selectedCurrencyBalance;
  final TextEditingController balanceTopUpController = TextEditingController();
  final TextEditingController amountTopUpController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Default selection: USD if available, otherwise the first option.
    selectedCurrencyAmount = currencySelectionOptions.firstWhere(
      (option) => option.currencyCode == 'USD',
      orElse: () => currencySelectionOptions.first,
    );
    selectedCurrencyBalance = currencySelectionOptions.firstWhere(
      (option) => option.currencyCode == 'USD',
      orElse: () => currencySelectionOptions.first,
    );
  }

  void _openCurrencySelectorBalance() async {
    CurrencyOption? result = await showModalBottomSheet<CurrencyOption>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CountryBottomSheetMenu(
        title: "Select a Country",
        options: currencySelectionOptions,
      ),
    );
    if (result != null) {
      setState(() {
        selectedCurrencyBalance = result;
      });
    }
  }

  void _openCurrencySelectorAmount() async {
    CurrencyOption? result = await showModalBottomSheet<CurrencyOption>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CountryBottomSheetMenu(
        title: "Select a Country",
        options: currencySelectionOptions,
      ),
    );
    if (result != null) {
      setState(() {
        selectedCurrencyAmount = result;
      });
    }
  }

  void _updateProvider() {
    ref
        .read(fundWalletProvider.notifier)
        .updateBalanceTopUp(balanceTopUpController.text);
    ref
        .read(fundWalletProvider.notifier)
        .updateAmountTopUp(amountTopUpController.text);
    ref
        .read(fundWalletProvider.notifier)
        .updateSelectedCurrencyBalance(selectedCurrencyBalance);
    ref
        .read(fundWalletProvider.notifier)
        .updateSelectedCurrencyAmount(selectedCurrencyAmount);
    // Payment method and financial institution updates can be added here if needed.
  }

  @override
  void dispose() {
    balanceTopUpController.dispose();
    amountTopUpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Fund Wallet"),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: HomeSection(
        child: Column(
          children: [
            SizedBox(height: 36.px),
            Container(
              height: MediaQuery.of(context).size.height * 0.6,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13.px),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Balance to Top Up Section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Balance to Top Up",
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 8.px),
                      TextField(
                        keyboardType: TextInputType.number,
                        controller: balanceTopUpController,
                        decoration: InputDecoration(
                          hintStyle: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  color:
                                      const Color.fromRGBO(108, 108, 112, 1)),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 12),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 13),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  selectedCurrencyBalance.flagPath,
                                  width: 24,
                                  height: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  selectedCurrencyBalance.currencyCode,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                SizedBox(
                                  height: 15,
                                  child: VerticalDivider(
                                    thickness: 1,
                                    color: const Color.fromARGB(
                                        255, 225, 225, 225),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          hintText: "50",
                          suffixIcon: GestureDetector(
                            onTap: _openCurrencySelectorBalance,
                            child:
                                const Icon(Icons.keyboard_arrow_down_rounded),
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 225, 225, 225),
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 225, 225, 225),
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(context).primaryColor,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Payment Method Section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Payment Method",
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 8),
                      BankOPtions(
                        heading: "Payment method",
                        items: [
                          "Bank of America",
                          "Chase Bank",
                          "Wells Fargo",
                          "Citibank",
                          "US Bank"
                        ],
                        hintText: "Payment Method",
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Amount to Top Up Section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Amount to Top Up",
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 8.px),
                      TextField(
                        keyboardType: TextInputType.number,
                        controller: amountTopUpController,
                        decoration: InputDecoration(
                          hintStyle: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  color:
                                      const Color.fromRGBO(108, 108, 112, 1)),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 12),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 13),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  selectedCurrencyAmount.flagPath,
                                  width: 24,
                                  height: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  selectedCurrencyAmount.currencyCode,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                SizedBox(
                                  height: 15,
                                  child: VerticalDivider(
                                    thickness: 1,
                                    color: const Color.fromARGB(
                                        255, 225, 225, 225),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          hintText: "50",
                          suffixIcon: GestureDetector(
                            onTap: _openCurrencySelectorAmount,
                            child:
                                const Icon(Icons.keyboard_arrow_down_rounded),
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 225, 225, 225),
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 225, 225, 225),
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(context).primaryColor,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Financial Institution Section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Financial institution",
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 8.px),
                      BankOPtions(
                        heading: "Select a bank",
                        items: [
                          "Bank of America",
                          "Chase Bank",
                          "Wells Fargo",
                          "Citibank",
                          "US Bank"
                        ],
                        hintText: "Select a bank",
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: SizedBox(
                  height: 50.px,
                  width: double.infinity,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.px),
                      ),
                    ),
                    onPressed: () {
                      _updateProvider();
                      Navigator.pushNamed(context, '/confirm_transaction');
                    },
                    child: const Text(
                      "Continue",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
