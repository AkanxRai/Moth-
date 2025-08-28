import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:ui_clone/providers/swap_provider.dart';

Future<double> fetchExchangeRate(String from, String to) async {
  try {
    final url = 'https://api.frankfurter.app/latest?from=$from&to=$to';
    final response = await http.get(Uri.parse(url));

    print("API Response Status Code: ${response.statusCode}");
    print("API Response Body: ${response.body}");

    if (response.statusCode == 200) {
      try {
        final data = json.decode(response.body);

        if (data['rates'] != null && data['rates'][to] != null) {
          final rate = data['rates'][to];
          print('Exchange rate: 1 $from = $rate $to');
          return rate;
        } else {
          print("Error: Currency rate not found in API response.");
          throw Exception("Currency rate not found");
        }
      } catch (e) {
        print("Error decoding or processing JSON: $e");
        throw Exception("Error processing API response");
      }
    } else {
      print(
          "Failed to load exchange rates. Status code: ${response.statusCode}");
      throw Exception('Failed to load exchange rates');
    }
  } catch (error, stackTrace) {
    print("Exception in fetchExchangeRate: $error");
    print("StackTrace: $stackTrace");
    rethrow;
  }
}

Future<void> convertCurrency(WidgetRef ref) async {
  final amount = ref.read(fromAmountProvider);
  final startChange = ref.read(startChangeProvider);
  if (amount <= 0) {
    ref.read(resultProvider.notifier).state = 0.0;
    return;
  }

  try {
    final fromCurrency = ref.read(fromCurrencyProvider);
    final toCurrency = ref.read(toCurrencyProvider);
    print("Converting currency:");
    print("  fromCurrency: $fromCurrency");
    print("  toCurrency: $toCurrency");

    final exchangeRate = await fetchExchangeRate(fromCurrency, toCurrency);
    print("Exchange rate: 1 $fromCurrency = $exchangeRate $toCurrency");
    ref.read(exchangeRateProvider.notifier).state = exchangeRate;

    if (startChange) {
      double convertedAmount = exchangeRate * amount;
      ref.read(resultProvider.notifier).state = convertedAmount;
    }

    print("Exchange Rate Provider Updated: ${ref.read(exchangeRateProvider)}");
  } catch (error, stackTrace) {
    print("Exception in convertCurrency: $error");
    print("StackTrace: $stackTrace");
    rethrow;
  }
}
