void main() {
  List<double> prices = [
    450,
    650,
    800,
    300,
    1200,
  ];

  // Select prices above 500
  var expensivePrices = prices
      .where((price) => price > 500)
      .toList();

  // Increase selected prices by 10%
  var increasedPrices = expensivePrices
      .map((price) => price * 1.10)
      .toList();

  // Calculate the total
  double total = increasedPrices.fold(
    0.0,
    (sum, price) => sum + price,
  );

  print('Prices above 500: $expensivePrices');

  print('Increased prices: $increasedPrices');

  print('Total: ${total.toStringAsFixed(2)}');
}