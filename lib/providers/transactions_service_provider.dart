import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/models/transactions.dart';

// Provider for TransactionService
final transactionServiceProvider = Provider<TransactionService>((ref) {
  return TransactionService();
});

// StreamProvider for user transactions
final userTransactionsProvider =
    StreamProvider.family<List<Transaction>, String>((ref, uid) {
  final transactionService = ref.watch(transactionServiceProvider);
  return transactionService.getUserTransactions(uid);
});
