class Business {
  final int? id;
  final String name;
  final String? subName;
  final String? address;
  final String? phone;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Business({
    this.id,
    required this.name,
    this.subName,
    this.address,
    this.phone,
    this.createdAt,
    this.updatedAt,
  });

  factory Business.fromJson(Map<String, dynamic> json) {
    return Business(
      id: json['id'],
      name: json['name'],
      subName: json['sub_name'],
      address: json['address'],
      phone: json['phone'],
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'sub_name': subName,
      'address': address,
      'phone': phone,
    };
  }
}