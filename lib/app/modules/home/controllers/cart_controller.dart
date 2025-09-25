import '../model/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartController {
  // Singleton pattern
  static final CartController _instance = CartController._internal();

  factory CartController() {
    return _instance;
  }

  CartController._internal();

  // Private list of cart items
  final List<CartItem> _items = [];

  // Getters
  List<CartItem> get items => _items;

  int get totalItems => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(
      0, (sum, item) => sum + (item.product.price * item.quantity));

  double get tax => subtotal * 0.1; // 10% tax

  double get total => subtotal + tax;

  // Methods
  void addItem(Product product, [int quantity = 1]) {
    final existingItemIndex = _items.indexWhere((item) => item.product.id == product.id);

    if (existingItemIndex >= 0) {
      // Update quantity if product already in cart
      _items[existingItemIndex].quantity += quantity;
    } else {
      // Add new item
      _items.add(CartItem(product: product, quantity: quantity));
    }
  }

  void updateItemQuantity(Product product, int quantity) {
    final existingItemIndex = _items.indexWhere((item) => item.product.id == product.id);

    if (existingItemIndex >= 0) {
      _items[existingItemIndex].quantity = quantity;
    }
  }

  void removeItem(Product product) {
    _items.removeWhere((item) => item.product.id == product.id);
  }

  void clearCart() {
    _items.clear();
  }

  bool isInCart(Product product) {
    return _items.any((item) => item.product.id == product.id);
  }
}