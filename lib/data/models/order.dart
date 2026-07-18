class OrderItem {
  final String id;
  final String productId;
  final String productName;
  final int quantity;
  final double price;

  OrderItem({
    required this.id,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] ?? '',
      productId: json['product_id'] ?? '',
      productName: json['product_name'] ?? '',
      quantity: json['quantity'] ?? 1,
      price: (json['price'] ?? 0).toDouble(),
    );
  }
}

class Order {
  final String id;
  final String status;
  final double totalAmount;
  final String shippingAddress;
  final String? notes;
  final String createdAt;
  final int itemsCount;
  final List<OrderItem>? items;

  Order({
    required this.id,
    required this.status,
    required this.totalAmount,
    required this.shippingAddress,
    this.notes,
    required this.createdAt,
    this.itemsCount = 0,
    this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? '',
      status: json['status'] ?? 'pending',
      totalAmount: (json['total_amount'] ?? 0).toDouble(),
      shippingAddress: json['shipping_address'] ?? '',
      notes: json['notes'],
      createdAt: json['created_at'] ?? '',
      itemsCount: json['items_count'] ?? 0,
      items: json['order_items'] != null
          ? (json['order_items'] as List).map((i) => OrderItem.fromJson(i)).toList()
          : null,
    );
  }
}
