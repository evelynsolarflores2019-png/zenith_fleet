import 'package:flutter/material.dart';
import '../models/product.dart';

class AppProvider extends ChangeNotifier {
  // Inventario de productos
  final List<Product> _products = [
    Product(id: '1', name: 'Producto 1', price: 10.50, stock: 100, barcode: '123456789'),
    Product(id: '2', name: 'Producto 2', price: 25.00, stock: 50, barcode: '987654321'),
    Product(id: '3', name: 'Producto 3', price: 15.75, stock: 75, barcode: '456789123'),
    Product(id: '4', name: 'Producto 4', price: 8.25, stock: 200, barcode: '789123456'),
    Product(id: '5', name: 'Producto 5', price: 30.00, stock: 30, barcode: '321654987'),
  ];

  // Carrito de compras actual
  final List<CartItem> _cart = [];

  // Historial de ventas
  final List<Sale> _sales = [];

  // Total acumulado de ventas
  double _totalSales = 0.0;

  // Alertas del sistema
  final List<String> _alerts = [];

  // Getters
  List<Product> get products => _products;
  List<CartItem> get cart => _cart;
  List<Sale> get sales => _sales;
  double get totalSales => _totalSales;
  List<String> get alerts => _alerts;

  // Calcular total del carrito
  double get cartTotal {
    return _cart.fold(0.0, (sum, item) => sum + item.total);
  }

  // Agregar producto al carrito
  void addToCart(Product product, {int quantity = 1}) {
    final existingIndex = _cart.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex >= 0) {
      _cart[existingIndex].quantity += quantity;
    } else {
      _cart.add(CartItem(product: product, quantity: quantity));
    }
    
    _checkStockAlerts();
    notifyListeners();
  }

  // Actualizar cantidad en el carrito
  void updateCartQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }
    
    final index = _cart.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      _cart[index].quantity = quantity;
      _checkStockAlerts();
      notifyListeners();
    }
  }

  // Remover producto del carrito
  void removeFromCart(String productId) {
    _cart.removeWhere((item) => item.product.id == productId);
    _checkStockAlerts();
    notifyListeners();
  }

  // Limpiar carrito
  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  // Finalizar venta
  void completeSale(String paymentMethod) {
    if (_cart.isEmpty) return;

    final sale = Sale(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: DateTime.now(),
      items: List.from(_cart),
      total: cartTotal,
      paymentMethod: paymentMethod,
    );

    _sales.add(sale);
    _totalSales += cartTotal;

    // Actualizar stock
    for (final item in _cart) {
      final productIndex = _products.indexWhere((p) => p.id == item.product.id);
      if (productIndex >= 0) {
        _products[productIndex] = _products[productIndex].copyWith(
          stock: _products[productIndex].stock - item.quantity,
        );
      }
    }

    _cart.clear();
    _checkStockAlerts();
    notifyListeners();
  }

  // Buscar producto por código
  Product? findProductByCode(String code) {
    try {
      return _products.firstWhere((product) => product.barcode == code);
    } catch (e) {
      return null;
    }
  }

  // Buscar producto por nombre
  List<Product> searchProducts(String query) {
    if (query.isEmpty) return _products;
    
    return _products.where((product) => 
      product.name.toLowerCase().contains(query.toLowerCase()) ||
      (product.barcode?.contains(query) ?? false)
    ).toList();
  }

  // Verificar alertas de stock
  void _checkStockAlerts() {
    _alerts.clear();
    
    for (final product in _products) {
      if (product.stock < 10) {
        _alerts.add('Stock bajo: ${product.name} (${product.stock} unidades)');
      }
    }
    
    if (_cart.isNotEmpty) {
      for (final item in _cart) {
        if (item.quantity > item.product.stock) {
          _alerts.add('Stock insuficiente: ${item.product.name}');
        }
      }
    }
  }

  // Agregar nuevo producto
  void addProduct(Product product) {
    _products.add(product);
    _checkStockAlerts();
    notifyListeners();
  }

  // Actualizar producto
  void updateProduct(Product product) {
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index >= 0) {
      _products[index] = product;
      _checkStockAlerts();
      notifyListeners();
    }
  }

  // Eliminar producto
  void deleteProduct(String productId) {
    _products.removeWhere((product) => product.id == productId);
    _checkStockAlerts();
    notifyListeners();
  }
}

