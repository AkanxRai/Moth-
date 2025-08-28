import 'package:flutter_riverpod/flutter_riverpod.dart';

//amount to be converted
final fromAmountProvider = StateProvider<double>((ref) => 1);
//the currency from which to be converted in text like 'usd'
final fromCurrencyProvider = StateProvider<String>((ref) => 'GBP');
final fromSymbolProvider = StateProvider<String>((ref) => '£');

//the currency to which to be converted in text like 'usd'
final toCurrencyProvider = StateProvider<String>((ref) => 'USD');
final toSymbolProvider = StateProvider<String>((ref) => '\$');
//the result of the conversion
final resultProvider = StateProvider<double>((ref) => 0);
final exchangeRateProvider = StateProvider<double>((ref) => 1);
final startChangeProvider = StateProvider<bool>((ref) => false);
