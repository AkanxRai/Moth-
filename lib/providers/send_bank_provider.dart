import 'package:flutter_riverpod/flutter_riverpod.dart';

class BankTransferDetails {
  final String amount;
  final String bank;
  final String fullName;
  final String reason;

  BankTransferDetails({
    required this.amount,
    required this.bank,
    required this.fullName,
    required this.reason,
  });

  BankTransferDetails copyWith({
    String? amount,
    String? bank,
    String? fullName,
    String? reason,
  }) {
    return BankTransferDetails(
      amount: amount ?? this.amount,
      bank: bank ?? this.bank,
      fullName: fullName ?? this.fullName,
      reason: reason ?? this.reason,
    );
  }
}

class SendBankNotifier extends StateNotifier<BankTransferDetails> {
  SendBankNotifier()
      : super(BankTransferDetails(amount: '', bank: '', fullName: '', reason: ''));

  void updateAmount(String amount) {
    state = state.copyWith(amount: amount);
  }

  void updateBank(String bank) {
    state = state.copyWith(bank: bank);
  }

  void updateFullName(String fullName) {
    state = state.copyWith(fullName: fullName);
  }

  void updateReason(String reason) {
    state = state.copyWith(reason: reason);
  }
}

final sendBankProvider =
    StateNotifierProvider<SendBankNotifier, BankTransferDetails>(
        (ref) => SendBankNotifier());
