class Product {
  final String id;
  final String name;
  final double price;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  double get total => product.price * quantity;
}

class OrderModel {
  final String id;
  final List<CartItem> items;
  final double total;
  final DateTime timestamp;

  OrderModel({
    required this.id,
    required this.items,
    required this.total,
    required this.timestamp,
  });
}
