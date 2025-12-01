class Product {
  final String id;
  final String name;
  final double price;
  final int stock;
  final String? barcode;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    this.barcode,
  });

  Product copyWith({
    String? id,
    String? name,
    double? price,
    int? stock,
    String? barcode,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      barcode: barcode ?? this.barcode,
    );
  }
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });

  double get total => product.price * quantity;
}

class Sale {
  final String id;
  final DateTime date;
  final List<CartItem> items;
  final double total;
  final String paymentMethod;

  Sale({
    required this.id,
    required this.date,
    required this.items,
    required this.total,
    required this.paymentMethod,
  });
}

class CashCount {
  final DateTime date;
  final double cash;
  final double cards;
  final double others;
  final double total;

  CashCount({
    required this.date,
    required this.cash,
    required this.cards,
    required this.others,
    required this.total,
  });
}

