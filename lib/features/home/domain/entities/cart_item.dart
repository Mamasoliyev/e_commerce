class CartItem {
  final String id;
  final String productId;
  final String name;
  final String imageUrl;
  final double price;
  final int qty;
  final Map<String, dynamic>? variant;
  final DateTime addedAt;

  CartItem({
    required this.id,
    required this.productId,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.qty,
    this.variant,
    required this.addedAt,
  });

  factory CartItem.empty() => CartItem(
    id: '',
    productId: '',
    name: '',
    imageUrl: '',
    price: 0,
    qty: 0,
    variant: null,
    addedAt: DateTime.now(),
  );
}
