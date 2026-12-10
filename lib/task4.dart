class Product {
  final String name;
  final double price;

  const Product({
    required this.name,
    required this.price,
  });

  // Getter
  String get productInfo {
    return '$name costs ${price.toStringAsFixed(2)}';
  }

  // Describe method
  String describe() {
    return 'This is a product called $name.';
  }

  // Asynchronous function
  Future<String> loadDescription() async {
    await Future.delayed(
      const Duration(seconds: 1),
    );

    return 'Description loaded for $name.';
  }
}

Future<void> main() async {
  const product = Product(
    name: 'Laptop',
    price: 750000,
  );

  print(product.describe());

  print(product.productInfo);

  String result = await product.loadDescription();

  print(result);
}