import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart'; // Assuming you are using sizer for .px extension

class CountryWallets extends StatefulWidget {
  final List<Map<String, String>> walletOptions;

  const CountryWallets({
    super.key,
    required this.walletOptions,
  });

  @override
  State<CountryWallets> createState() => _CountryWalletsState();
}

class _CountryWalletsState extends State<CountryWallets> {
  String? selectedWallet;

  @override
  void initState() {
    super.initState();
    // Initialize selected wallet using the passed walletOptions list
    selectedWallet = widget.walletOptions[0]["name"];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color.fromARGB(255, 225, 225, 225),
        ),
        borderRadius: BorderRadius.circular(8.px),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: selectedWallet,
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
          dropdownColor: Colors.white,
          style: Theme.of(context).textTheme.bodySmall,
          onChanged: (String? newValue) {
            setState(() {
              selectedWallet = newValue;
            });
          },
          items: widget.walletOptions.map<DropdownMenuItem<String>>((wallet) {
            return DropdownMenuItem<String>(
              value: wallet["name"],
              child: Row(
                children: [
                  // Display wallet image
                  Image.asset(
                    wallet["asset"]!,
                    width: 25,
                  ),
                  const SizedBox(width: 8),
                  // Display wallet name
                  Text(
                    wallet["name"]!,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
