class Order {
  String product;
  int quantity;
  double price;

  Order({
    required this.product,
    required this.quantity,
    required this.price,
  });

  double get total => quantity * price;
}
