import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/country_bottom_sheet_menu.dart';
import 'package:ui_clone/models/currency_converter.dart';
import 'package:ui_clone/models/currency_options.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/providers/swap_provider.dart';
import 'package:ui_clone/widgets/home_section.dart';

class SwapHome extends ConsumerStatefulWidget {
  const SwapHome({super.key});

  @override
  ConsumerState<SwapHome> createState() => _SwapHomeState();
}

class _SwapHomeState extends ConsumerState<SwapHome> {
  late CurrencyOption selectedCurrencyFrom;
  late CurrencyOption selectedCurrencyTo;
  final convertFromController = TextEditingController();
  final convertToController = TextEditingController();

  @override
  void initState() {
    super.initState();
    selectedCurrencyFrom = currencySelectionOptions.firstWhere(
      (option) => option.currencyCode == 'GBP',
      orElse: () => currencySelectionOptions.first,
    );
    selectedCurrencyTo = currencySelectionOptions.firstWhere(
      (option) => option.currencyCode == 'USD',
      orElse: () => currencySelectionOptions.first,
    );

    _updateProvider();

    // Call conversion after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await convertCurrency(ref);
    });
  }

  void _openCurrencySelectorFrom() async {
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
        selectedCurrencyFrom = result;
      });
      _updateProvider();
      await convertCurrency(ref);
    }
  }

  void _openCurrencySelectorTo() async {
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
        selectedCurrencyTo = result;
      });
      _updateProvider();
      await convertCurrency(ref);
    }
  }

  @override
  void dispose() {
    convertFromController.dispose();
    convertToController.dispose();
    super.dispose();
  }

  void _updateProvider() {
    ref.read(fromCurrencyProvider.notifier).state =
        selectedCurrencyFrom.currencyCode;
    ref.read(fromSymbolProvider.notifier).state = selectedCurrencyFrom.symbol;
    ref.read(toCurrencyProvider.notifier).state =
        selectedCurrencyTo.currencyCode;
    ref.read(toSymbolProvider.notifier).state = selectedCurrencyTo.symbol;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
          text: "Convert ${selectedCurrencyFrom.currencyCode}",
          color: Colors.transparent),
      body: Column(
        children: [
          Text("Wallet Balance \$50,344.00"),
          HomeSection(
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 27),
                  const Text("Convert"),
                  const SizedBox(height: 8),
                  TextField(
                    keyboardType: TextInputType.number,
                    controller: convertFromController,
                    decoration: InputDecoration(
                      hintStyle: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(
                              color: const Color.fromRGBO(108, 108, 112, 1)),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 16, horizontal: 12),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 13),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              selectedCurrencyFrom.flagPath,
                              width: 24,
                              height: 24,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              selectedCurrencyFrom.currencyCode,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(
                              height: 15,
                              child: VerticalDivider(
                                thickness: 1,
                                color: Color.fromARGB(255, 225, 225, 225),
                              ),
                            ),
                          ],
                        ),
                      ),
                      hintText: "${selectedCurrencyFrom.symbol}800",
                      suffixIcon: GestureDetector(
                        onTap: _openCurrencySelectorFrom,
                        child: const Icon(Icons.keyboard_arrow_down_rounded),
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
                    onChanged: (value) async {
                      setState(() {
                        ref.read(startChangeProvider.notifier).state = true;
                        _updateProvider();
                        final parsedValue = double.tryParse(value) ?? 0.0;
                        ref.read(fromAmountProvider.notifier).state =
                            parsedValue;
                      });
                      if (value.isEmpty) {
                        // Clear the result when the field is empty.
                        ref.read(resultProvider.notifier).state = 0.0;
                      } else {
                        await convertCurrency(ref);
                      }
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    child: Row(
                      children: [
                        const Text("Exchange Rate "),
                        Text(
                            "${ref.watch(fromSymbolProvider)}${ref.watch(exchangeRateProvider)} = ${ref.watch(toSymbolProvider)}1"),
                      ],
                    ),
                  ),
                  const Text("To"),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: _openCurrencySelectorTo,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 16, horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color.fromARGB(255, 225, 225, 225),
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                selectedCurrencyTo.flagPath,
                                width: 24,
                                height: 24,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                selectedCurrencyTo.currencyCode,
                                style:
                                    TextStyle(), // Adjust text style as needed
                              ),
                              const SizedBox(
                                height: 15,
                                child: VerticalDivider(
                                  thickness: 1,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${selectedCurrencyTo.symbol}${ref.watch(resultProvider)}',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          const Icon(Icons.keyboard_arrow_down_rounded),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 44),
        child: HomeSection(
          child: BlackTextButton(
            text: "Next",
            onPressed: () {
              Navigator.pushNamed(
                context,
                "/swap_confirm_transaction",
              );
            },
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
