import 'product.dart';

class CartItem {
  final String id;
  final int quantity;
  final Product product;
  final double subtotal;

  CartItem({
    required this.id,
    required this.quantity,
    required this.product,
    required this.subtotal,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      quantity: json['quantity'] ?? 1,
      product: Product.fromJson(json['product']),
      subtotal: (json['subtotal'] ?? 0).toDouble(),
    );
  }
}

class CartResponse {
  final String cartId;
  final List<CartItem> items;
  final int totalItems;
  final double grandTotal;

  CartResponse({
    required this.cartId,
    required this.items,
    required this.totalItems,
    required this.grandTotal,
  });

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    return CartResponse(
      cartId: json['cart_id'],
      items: (json['items'] as List).map((i) => CartItem.fromJson(i)).toList(),
      totalItems: json['total_items'] ?? 0,
      grandTotal: (json['grand_total'] ?? 0).toDouble(),
    );
  }
}
