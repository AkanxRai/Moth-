import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart'; // For .px extension

/// Model class for a currency option.
class CurrencyOption {
  final String currencyName;
  final String currencyCode;
  final String flagPath;
  final String symbol;

  CurrencyOption({
    required this.currencyName,
    required this.currencyCode,
    required this.flagPath,
    this.symbol = '₦',
  });
}

/// A custom widget for showing a modal bottom sheet to select a currency.
class CountryBottomSheetMenu extends StatelessWidget {
  final List<CurrencyOption> options;
  final String title;

  const CountryBottomSheetMenu({
    super.key,
    required this.options,
    required this.title,
  });

  /// Builds a tile for each currency option.
  Widget _buildCurrencyTile(BuildContext context, CurrencyOption option) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: Image.asset(
          option.flagPath,
          width: 38.px,
          height: 38.px,
        ),
        title: Text(
          option.currencyName,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          option.currencyCode,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        onTap: () {
          Navigator.of(context).pop(option);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.6,
      width: double.infinity,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10.0),
            topRight: Radius.circular(10.0),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(left: 16.5.px, right: 15.5.px),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 15,
              ),
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color.fromRGBO(225, 225, 225, 1),
                  ),
                  child: Text(""),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30, left: 16),
                child: Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(height: 20.px),
              // Build the currency tiles with dividers in between.
              for (int i = 0; i < options.length; i++) ...[
                _buildCurrencyTile(context, options[i]),
                if (i < options.length - 1)
                  Divider(
                    height: 0.5.px,
                    color: const Color.fromRGBO(225, 225, 225, 1),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
