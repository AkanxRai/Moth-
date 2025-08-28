import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/providers/wallet_money_provider.dart';

class WalletBalance extends ConsumerStatefulWidget {
  const WalletBalance({super.key});

  @override
  ConsumerState<WalletBalance> createState() => _WalletBalanceState();
}

class _WalletBalanceState extends ConsumerState<WalletBalance> {
  bool balanceVisible = false;
  String selectedCurrency = 'United States Dollar';
  String selectedFlag = 'assets/images/Clip path group.png';
  String selectedCurrencySymbol = '\$';
  String selectedAmount = '';

  late TextEditingController _amountController;
  late TextEditingController _symbolController;

  @override
  void initState() {
    super.initState();
    selectedAmount = ref.read(walletMoneyProvider('USD')).toString();
    _amountController = TextEditingController(text: selectedAmount);
    _symbolController = TextEditingController(text: selectedCurrencySymbol);
  }

  void _modalBottomSheetMenu() {
    showModalBottomSheet(
      enableDrag: true,
      backgroundColor: Colors.white,
      context: context,
      builder: (builder) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.6,
          width: double.infinity,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(10.0),
                topRight: const Radius.circular(10.0),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 16.5.px, right: 15.5.px),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 15),
                  Center(
                    child: Container(
                      width: 50,
                      height: 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: const Color.fromRGBO(225, 225, 225, 1),
                      ),
                      child: const Text(""),
                    ),
                  ),
                  Text(
                    "Select a Wallet",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 40.px),
                  _buildCurrencyTile(
                    context,
                    'United States Dollar',
                    'USD',
                    ref.watch(walletMoneyProvider('USD')).toString(),
                    '\$',
                    'assets/images/usa.png',
                  ),
                  const Divider(
                    height: 0.5,
                    color: Color.fromRGBO(225, 225, 225, 1),
                  ),
                  _buildCurrencyTile(
                    context,
                    'Nigerian Naira',
                    'NGN',
                    '3,000.00',
                    '₦',
                    'assets/images/nigeria.png',
                  ),
                  const Divider(
                    height: 0.5,
                    color: Color.fromRGBO(225, 225, 225, 1),
                  ),
                  _buildCurrencyTile(
                    context,
                    'British Pound',
                    'GBP',
                    ref.watch(walletMoneyProvider('GBP')).toString(),
                    '£',
                    'assets/images/aust.png',
                  ),
                  const Divider(
                    height: 0.5,
                    color: Color.fromRGBO(225, 225, 225, 1),
                  ),
                  _buildCurrencyTile(
                    context,
                    'Euro',
                    'EUR',
                    ref.watch(walletMoneyProvider('EUR')).toString(),
                    '€',
                    'assets/images/euro.png',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCurrencyTile(
    BuildContext context,
    String currency,
    String code,
    String amount,
    String symbol,
    String flag,
  ) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: Image.asset(
          flag,
          width: 38.px,
          height: 38.px,
        ),
        title: Text(
          currency,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(code, style: Theme.of(context).textTheme.bodySmall),
        trailing: Text(
          symbol + amount,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        onTap: () {
          setState(() {
            selectedCurrency = currency;
            selectedFlag = flag;
            selectedAmount = amount;
            selectedCurrencySymbol = symbol;
            _amountController.text = selectedAmount;
            _symbolController.text = selectedCurrencySymbol;
            ref.read(walletCurrencySymbolProvider.notifier).state =
                selectedCurrencySymbol;
            ref.read(walletCurrencyProvider.notifier).state = selectedCurrency;
          });
          Navigator.of(context).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String star = '*';
    return ClipRRect(
      borderRadius: BorderRadius.circular(13.px),
      child: Container(
        height: 130.px,
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.black,
        ),
        child: Stack(
          children: [
            Positioned(
              top: -90.px,
              left: 210.px,
              child: Container(
                width: 213.5.px,
                height: 213.5.px,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color.fromRGBO(0, 41, 148, 1),
                ),
              ),
            ),
            Positioned(
              top: 80,
              left: 250,
              child: Container(
                width: 150,
                height: 150,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color.fromRGBO(44, 145, 255, 1),
                ),
              ),
            ),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(14.px, 18.px, 0, 0),
                      child: Container(
                        width: 180.px,
                        height: 30.px,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25.px),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 1.px),
                          child: GestureDetector(
                            onTap: _modalBottomSheetMenu,
                            child: CurrentCurrency(
                              currency: selectedCurrency,
                              flag: selectedFlag,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(0, 18.px, 14.px, 0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/fund_wallet');
                        },
                        child: Container(
                          width: 64.px,
                          height: 25.px,
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(25.px),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Top Up +',
                            style: TextStyle(
                              fontSize: 10.px,
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(14.px, 10.px, 0, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        // selectedCurrencySymbol,
                        ref.watch(walletCurrencySymbolProvider),
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 30.px,
                        ),
                      ),
                      SizedBox(width: 5.px),
                      Text(
                        balanceVisible
                            ? selectedAmount
                            : "${star * selectedAmount.length}",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 30.px,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          balanceVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        color: Colors.white,
                        onPressed: () {
                          setState(() {
                            balanceVisible = !balanceVisible;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CurrentCurrency extends StatelessWidget {
  final String currency;
  final String flag;
  const CurrentCurrency({
    super.key,
    required this.currency,
    required this.flag,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Image.asset(
          flag,
          width: 16.px,
          height: 16.px,
        ),
        Text(
          currency,
          style: TextStyle(
            fontSize: 12.px,
            fontWeight: FontWeight.w400,
          ),
        ),
        const Icon(Icons.keyboard_arrow_down),
      ],
    );
  }
}
