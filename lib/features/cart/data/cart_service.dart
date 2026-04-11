import 'package:flutter/foundation.dart';
import '../../../core/models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, required this.quantity});
}

class CartService {
  // Singleton pattern
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final ValueNotifier<List<CartItem>> cartItems = ValueNotifier<List<CartItem>>([]);

  void addToCart(Product product) {
    final index = cartItems.value.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      cartItems.value[index].quantity++;
      // Notify listeners of the change
      cartItems.notifyListeners();
    } else {
      cartItems.value = List.from(cartItems.value)..add(CartItem(product: product, quantity: 1));
    }
  }

  void removeFromCart(String productId) {
    cartItems.value = List.from(cartItems.value)..removeWhere((item) => item.product.id == productId);
  }

  void updateQuantity(String productId, int delta) {
    final index = cartItems.value.indexWhere((item) => item.product.id == productId);
    if (index != -1) {
      final newQuantity = cartItems.value[index].quantity + delta;
      if (newQuantity > 0) {
        cartItems.value[index].quantity = newQuantity;
        cartItems.notifyListeners();
      } else {
        removeFromCart(productId);
      }
    }
  }

  void clearCart() {
    cartItems.value = [];
  }

  double get subtotal => cartItems.value.fold(0, (sum, item) => sum + (item.product.price * item.quantity));
  
  int get itemCount => cartItems.value.fold(0, (sum, item) => sum + item.quantity);
}
