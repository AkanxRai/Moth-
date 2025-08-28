import 'dart:async';
import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_provider.dart';
import 'package:http/http.dart' as http;

/// A [StateNotifier] that computes and holds the current wallet balance.
class WalletMoneyNotifier extends StateNotifier<double> {
  final FirebaseFirestore firestore;
  final String userId;

  /// The target currency code (e.g., 'EUR'). If empty or 'usd', no conversion is applied.
  final String currency;
  StreamSubscription<QuerySnapshot>? _subscription;

  WalletMoneyNotifier({
    required this.firestore,
    required this.userId,
    required this.currency,
  }) : super(0.0) {
    // Listen to transactions for the given user if logged in.
    if (userId.isNotEmpty) {
      _subscription = firestore
          .collection('transactions')
          .where('uid', isEqualTo: userId)
          .snapshots()
          .listen(_updateWallet);
    }
  }

  /// Fetches the exchange rate from [from] to [to] using the Frankfurter API.
  Future<double> _fetchExchangeRate(String from, String to) async {
    final url = 'https://api.frankfurter.app/latest?from=$from&to=$to';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['rates'] != null && data['rates'][to] != null) {
        final rate = data['rates'][to];
        return rate.toDouble();
      } else {
        throw Exception("Currency rate not found");
      }
    } else {
      throw Exception('Failed to load exchange rates');
    }
  }

  /// Computes the wallet balance based on fetched transactions.
  Future<void> _updateWallet(QuerySnapshot snapshot) async {
    double total = 0.0;
    for (var doc in snapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final amount = (data['amount'] as num).toDouble();
      final type = (data['type'] as String).toLowerCase();

      if (type == 'credit') {
        total += amount;
      } else if (type == 'debit') {
        total -= amount;
      }
    }

    // If a target currency is provided (and it's not USD), fetch the conversion rate and update the total.
    if (currency.isNotEmpty && currency.toLowerCase() != 'usd') {
      try {
        final rate = await _fetchExchangeRate('USD', currency.toUpperCase());
        total = total * rate;
      } catch (e) {
        print("Error fetching exchange rate: $e");
        // You might decide to show an error or fallback to USD conversion.
      }
    }

    // Update the state and also store the balance in the database if it changed.
    if (total != state) {
      state = total;
      firestore.collection('wallet').doc(userId).set({'balance': total});
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

/// A provider for the [WalletMoneyNotifier] that computes the wallet money.
/// Modify the `currency` parameter below to change the target currency. If set to 'usd' or empty, no conversion occurs.
final walletMoneyProvider =
    StateNotifierProvider.family<WalletMoneyNotifier, double, String>(
        (ref, currency) {
  final firestore = ref.watch(firestoreProvider);
  final userAsyncValue = ref.watch(userProvider);

  return userAsyncValue.when(
    data: (user) {
      if (user != null) {
        return WalletMoneyNotifier(
            firestore: firestore, userId: user.uid, currency: currency);
      } else {
        return WalletMoneyNotifier(
            firestore: firestore, userId: '', currency: currency);
      }
    },
    loading: () => WalletMoneyNotifier(
        firestore: firestore, userId: '', currency: currency),
    error: (err, stack) => WalletMoneyNotifier(
        firestore: firestore, userId: '', currency: currency),
  );
});

/// A provider for the wallet currency symbol.
final walletCurrencySymbolProvider = StateProvider<String>((ref) {
  return '\$';
});
final walletCurrencyProvider = StateProvider<String>((ref) {
  return 'USD';
});
