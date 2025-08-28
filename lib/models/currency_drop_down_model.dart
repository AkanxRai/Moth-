class CurrencyOption {
  final String currencyName;
  final String currencyCode;
  final String symbol;
  final String flagPath;
  final String? money; 

  CurrencyOption({
    required this.currencyName,
    required this.currencyCode,
    required this.symbol,
    required this.flagPath,
    this.money,
  });
}
