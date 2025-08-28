import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/bank_options.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:ui_clone/models/custom_text_form_field.dart';
import 'package:ui_clone/providers/send_bank_provider.dart';

class BankTransfer extends ConsumerStatefulWidget {
  const BankTransfer({super.key});

  @override
  ConsumerState<BankTransfer> createState() => _BankTransferState();
}

class _BankTransferState extends ConsumerState<BankTransfer> {
  final amountController = TextEditingController();
  final fullNameController = TextEditingController();
  final reasonController = TextEditingController();
  String selectedBank = '';

  @override
  void dispose() {
    amountController.dispose();
    fullNameController.dispose();
    reasonController.dispose();
    super.dispose();
  }

  void _updateProvider() {
    ref.read(sendBankProvider.notifier).updateAmount(amountController.text);
    ref.watch(sendBankProvider).bank;
    ref.read(sendBankProvider.notifier).updateFullName(fullNameController.text);
    ref.read(sendBankProvider.notifier).updateReason(reasonController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(text: "Send Money", color: Colors.transparent),
      body: SingleChildScrollView(
        child: HomeSection(
          child: Form(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 39),
                Text(
                  "Enter Amount",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8),
                CustomTextFormField(
                  controller: amountController,
                  hintText: "Enter amount",
                ),
                SizedBox(height: 20),
                Text("Select a Bank"),
                SizedBox(height: 8),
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
                SizedBox(height: 20),
                Text(
                  "Full Name",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8),
                CustomTextFormField(
                  controller: fullNameController,
                  hintText: "Full Name",
                ),
                SizedBox(height: 20),
                Text(
                  "Reason for Payment",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8),
                CustomTextFormField(
                  controller: reasonController,
                  hintText: "Enter Note",
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: HomeSection(
          child: BlackTextButton(
            text: "Send Money",
            onPressed: () {
              _updateProvider();
              Navigator.pushNamed(context, '/send_money_confirmation');
            },
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
