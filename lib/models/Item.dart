class Item {
  final int? id;
  final String name;
  final String type;
  final double sellingPrice;
  final double purchasePrice;
  final int stock;
  final String? barcode;

  Item({
    this.id,
    required this.name,
    required this.type,
    required this.sellingPrice,
    required this.purchasePrice,
    required this.stock,
    this.barcode,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      sellingPrice: json['selling_price']?.toDouble() ?? 0.0,
      purchasePrice: json['purchase_price']?.toDouble() ?? 0.0,
      stock: json['stock'] ?? 0,
      barcode: json['barcode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'selling_price': sellingPrice,
      'purchase_price': purchasePrice,
      'stock': stock,
      'barcode': barcode,
    };
  }
}