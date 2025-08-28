import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/models/country_bottom_sheet_menu.dart';
import 'package:ui_clone/models/currency_options.dart';

class FundWalletState {
  final String balanceTopUp;
  final String amountTopUp;
  final CurrencyOption selectedCurrencyBalance;
  final CurrencyOption selectedCurrencyAmount;
  final String paymentMethod;
  final String financialInstitution;

  const FundWalletState({
    this.balanceTopUp = '',
    this.amountTopUp = '',
    required this.selectedCurrencyBalance,
    required this.selectedCurrencyAmount,
    this.paymentMethod = '',
    this.financialInstitution = '',
  });

  FundWalletState copyWith({
    String? balanceTopUp,
    String? amountTopUp,
    CurrencyOption? selectedCurrencyBalance,
    CurrencyOption? selectedCurrencyAmount,
    String? paymentMethod,
    String? financialInstitution,
  }) {
    return FundWalletState(
      balanceTopUp: balanceTopUp ?? this.balanceTopUp,
      amountTopUp: amountTopUp ?? this.amountTopUp,
      selectedCurrencyBalance:
          selectedCurrencyBalance ?? this.selectedCurrencyBalance,
      selectedCurrencyAmount:
          selectedCurrencyAmount ?? this.selectedCurrencyAmount,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      financialInstitution: financialInstitution ?? this.financialInstitution,
    );
  }
}

class FundWalletNotifier extends StateNotifier<FundWalletState> {
  FundWalletNotifier({
    required CurrencyOption initialCurrencyBalance,
    required CurrencyOption initialCurrencyAmount,
  }) : super(FundWalletState(
          selectedCurrencyBalance: initialCurrencyBalance,
          selectedCurrencyAmount: initialCurrencyAmount,
        ));

  void updateBalanceTopUp(String value) {
    state = state.copyWith(balanceTopUp: value);
  }

  void updateAmountTopUp(String value) {
    state = state.copyWith(amountTopUp: value);
  }

  void updateSelectedCurrencyBalance(CurrencyOption option) {
    state = state.copyWith(selectedCurrencyBalance: option);
  }

  void updateSelectedCurrencyAmount(CurrencyOption option) {
    state = state.copyWith(selectedCurrencyAmount: option);
  }

  // If your BankOPtions widget later supports callbacks, you can update these.
  void updatePaymentMethod(String value) {
    state = state.copyWith(paymentMethod: value);
  }

  void updateFinancialInstitution(String value) {
    state = state.copyWith(financialInstitution: value);
  }
}

final fundWalletProvider =
    StateNotifierProvider<FundWalletNotifier, FundWalletState>((ref) {
  // Use USD as the default if available.
  CurrencyOption initialOption = currencySelectionOptions.firstWhere(
    (option) => option.currencyCode == 'USD',
    orElse: () => currencySelectionOptions.first,
  );
  return FundWalletNotifier(
    initialCurrencyBalance: initialOption,
    initialCurrencyAmount: initialOption,
  );
});
