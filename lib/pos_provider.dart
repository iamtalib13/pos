import 'package:flutter/material.dart';
import 'models.dart';

class POSProvider with ChangeNotifier {
  final List<Product> _products = [
    Product(id: '1', name: 'Burger', price: 5.99, category: 'Food'),
    Product(id: '2', name: 'Pizza', price: 8.99, category: 'Food'),
    Product(id: '3', name: 'Coke', price: 1.50, category: 'Drinks'),
    Product(id: '4', name: 'Fries', price: 2.99, category: 'Food'),
    Product(id: '5', name: 'Coffee', price: 3.50, category: 'Drinks'),
    Product(id: '6', name: 'Sandwich', price: 4.50, category: 'Food'),
    Product(id: '7', name: 'Salad', price: 6.50, category: 'Food'),
    Product(id: '8', name: 'Water', price: 1.00, category: 'Drinks'),
  ];

  final Map<String, CartItem> _cartItems = {};
  final List<OrderModel> _orders = [];

  String _searchQuery = '';
  String _selectedCategory = 'All';

  String get selectedCategory => _selectedCategory;
  List<String> get categories => ['All', 'Food', 'Drinks', 'Snacks'];

  List<CartItem> get cartItems => _cartItems.values.toList();
  List<OrderModel> get orders => _orders.reversed.toList();

  List<Product> get filteredProducts {
    return _products.where((product) {
      final matchesCategory = _selectedCategory == 'All' || product.category == _selectedCategory;
      final matchesSearch = product.name.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  double get totalAmount {
    return _cartItems.values.fold(0.0, (sum, item) => sum + item.total);
  }

  double _taxPercentage = 10.0;
  double _discountAmount = 0.0;

  double get taxPercentage => _taxPercentage;
  double get discountAmount => _discountAmount;

  void setTaxPercentage(double value) {
    _taxPercentage = value;
    notifyListeners();
  }

  void setDiscountAmount(double value) {
    _discountAmount = value;
    notifyListeners();
  }

  double get subtotal => totalAmount;
  double get tax => (subtotal - _discountAmount) * (_taxPercentage / 100);
  double get grandTotal => (subtotal - _discountAmount) + tax;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void addToCart(Product product) {
    if (_cartItems.containsKey(product.id)) {
      _cartItems[product.id]!.quantity += 1;
    } else {
      _cartItems[product.id] = CartItem(product: product);
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cartItems.remove(productId);
    notifyListeners();
  }

  void decrementQuantity(String productId) {
    if (!_cartItems.containsKey(productId)) return;
    if (_cartItems[productId]!.quantity > 1) {
      _cartItems[productId]!.quantity -= 1;
    } else {
      _cartItems.remove(productId);
    }
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  void createOrder() {
    if (_cartItems.isEmpty) return;
    
    final newOrder = OrderModel(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      items: List.from(_cartItems.values),
      total: grandTotal,
      timestamp: DateTime.now(),
    );
    
    _orders.add(newOrder);
    _cartItems.clear();
    notifyListeners();
  }
}
