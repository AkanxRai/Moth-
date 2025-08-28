import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/custom_text_form_field.dart';
import 'package:ui_clone/models/go_back_home.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:ui_clone/providers/firebase_provider.dart';
import 'package:ui_clone/providers/transactions_service_provider.dart';
import 'package:ui_clone/models/transactions.dart';

class RequestMothUserMoney extends ConsumerWidget {
  const RequestMothUserMoney({super.key});

  Future<void> _requestMoney(
      BuildContext context, WidgetRef ref, String amount, String reason) async {
    final transactionService = ref.read(transactionServiceProvider);
    final userState = ref.watch(userProvider);
    final userId = userState.when(
      data: (user) => user?.uid ?? '',
      loading: () => '',
      error: (err, stack) => '',
    );

    if ( amount.isEmpty || reason.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill in all fields.')),
      );
      return;
    }

    final transaction = Transaction(
      id: '', // Firestore will auto-generate an ID
      reason: reason,
      amount: double.parse(amount),
      dateTime: DateTime.now(),
      uid: userId,
      type: TransactionType.credit,
    );

    try {
      await transactionService.addTransaction(transaction);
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
              'You Requested \$$amount from @AmaraAyana',
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  goBackHome(context);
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
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to request money: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TextEditingController amountController = TextEditingController();
    final TextEditingController reasonController = TextEditingController();

    return Scaffold(
      appBar: CustomAppBar(
          height: 45, text: "Request Money", color: Colors.transparent),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text("Wallet Balance \$50,344.00"),
            SizedBox(height: 30),
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color.fromRGBO(238, 221, 252, 1),
                    child: Text("A"),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Amara Ayana",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Text("@AmaraAyana",
                      style: Theme.of(context).textTheme.bodyMedium)
                ],
              ),
            ),
            HomeSection(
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
                      hintText: "Enter amount",
                      controller: amountController,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Note",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    CustomTextFormField(
                      hintText: "What is it for",
                      controller: reasonController,
                    ),
                    SizedBox(height: 52),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: HomeSection(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BlackTextButton(
              text: "Request Money",
              onPressed: () => _requestMoney(
                context,
                ref,
                amountController.text,
                reasonController.text,
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}