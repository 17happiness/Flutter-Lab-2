double price({
  required double unit,
  required int quantity,
  double discount = 0,
}) {
  return unit * quantity * (1 - discount);
}

void main() {
  // First call uses the default discount
  print(price(unit: 100, quantity: 2));

  // Second call uses a 10% discount
  print(price(
    unit: 250,
    quantity: 3,
    discount: 0.1,
  ));

  // Third call uses a 20% discount
  print(price(
    unit: 500,
    quantity: 2,
    discount: 0.2,
  ));
}