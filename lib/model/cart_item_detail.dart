class CartItemDetail {
  final int productId;
  final int quantity;
  final String title;
  final String imageUrl;
  final double price;
  final String color;
  final String size;

  const CartItemDetail({
    required this.productId,
    required this.quantity,
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.color,
    required this.size,
  });

  CartItemDetail copyWith({
    int? productId,
    int? quantity,
    String? title,
    String? imageUrl,
    double? price,
    String? color,
    String? size,
  }) {
    return CartItemDetail(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      title: title ?? this.title,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      color: color ?? this.color,
      size: size ?? this.size,
    );
  }
}