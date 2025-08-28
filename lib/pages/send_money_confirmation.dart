import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/transactions.dart';
import 'package:ui_clone/providers/firebase_provider.dart';
import 'package:ui_clone/providers/transactions_service_provider.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/providers/send_bank_provider.dart';

class SendMoneyConfirmation extends ConsumerWidget {
  const SendMoneyConfirmation({super.key});

  Future<void> _confirmTransaction(
    BuildContext context,
    WidgetRef ref,
    String reason,
    double amount,
    String uid,
  ) async {
    final transactionService = ref.read(transactionServiceProvider);
    final transaction = Transaction(
      id: '', // Firestore will auto-generate an ID
      reason: reason,
      amount: amount,
      dateTime: DateTime.now(),
      uid: uid,
      type: TransactionType.debit,
    );

    try {
      await transactionService.addTransaction(transaction);
      Navigator.pushNamed(context, '/enter_pin');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add transaction: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userState = ref.watch(userProvider);

    final bankTransferDetails = ref.watch(sendBankProvider);
    final userId = userState.when(
      data: (user) => user?.uid ?? '',
      loading: () => '',
      error: (err, stack) => '',
    );

    return Scaffold(
      appBar: CustomAppBar(text: "Confirmation", color: Colors.transparent),
      body: HomeSection(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 44),
            Text(
              "Send \$${bankTransferDetails.amount}",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: 49),
            _buildDetailRow(
                context, "Sender Name", bankTransferDetails.fullName),
            _buildDivider(),
            _buildDetailRow(context, "Account Number", "0218960567"),
            _buildDivider(),
            _buildDetailRow(context, "Bank Name", bankTransferDetails.bank),
            _buildDivider(),
            _buildDetailRow(
                context, "Amount", "\$${bankTransferDetails.amount}"),
            _buildDivider(),
            _buildDetailRow(context, "Reason", bankTransferDetails.reason),
            _buildDivider(),
            _buildDetailRow(context, "Recipient Receives", "\$491"),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 44),
                child: Align(
                  alignment: AlignmentDirectional.bottomStart,
                  child: BlackTextButton(
                    text: "Confirm",
                    onPressed: () => _confirmTransaction(
                      context,
                      ref,
                      bankTransferDetails.reason,
                      double.parse(bankTransferDetails.amount),
                      userId,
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

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: Color.fromRGBO(108, 108, 112, 1)),
        ),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontSize: 14.px),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Divider(),
    );
  }
}
