class OrderItem {
  final String productId;
  final String name;
  final double price;
  final int qty;
  final String? variant;

  OrderItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.qty,
    this.variant,
  });
}
