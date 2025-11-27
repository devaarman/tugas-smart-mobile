class SaleItem {
  final int itemId;
  final int quantity;
  final double price;

  SaleItem({
    required this.itemId,
    required this.quantity,
    required this.price,
  });

  factory SaleItem.fromJson(Map<String, dynamic> json) {
    return SaleItem(
      itemId: json['item_id'],
      quantity: json['quantity'],
      price: json['price'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'item_id': itemId,
      'quantity': quantity,
      'price': price,
    };
  }
}

class Sale {
  final int? id;
  final String transactionDate;
  final double totalAmount;
  final String paymentMethod;
  final List<SaleItem>? items;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Sale({
    this.id,
    required this.transactionDate,
    required this.totalAmount,
    this.paymentMethod = 'cash',
    this.items,
    this.createdAt,
    this.updatedAt,
  });

  factory Sale.fromJson(Map<String, dynamic> json) {
    return Sale(
      id: json['id'],
      transactionDate: json['transaction_date'],
      totalAmount: json['total_amount'].toDouble(),
      paymentMethod: json['payment_method'] ?? 'cash',
      items: json['items'] != null
          ? (json['items'] as List).map((item) => SaleItem.fromJson(item)).toList()
          : null,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transaction_date': transactionDate,
      'total_amount': totalAmount,
      'payment_method': paymentMethod,
      'items': items?.map((item) => item.toJson()).toList(),
    };
  }
}