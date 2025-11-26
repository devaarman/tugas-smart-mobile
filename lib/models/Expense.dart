class Expense {
  final int? id;
  final String expenseDate;
  final String? description;
  final double amount;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Expense({
    this.id,
    required this.expenseDate,
    this.description,
    required this.amount,
    this.createdAt,
    this.updatedAt,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      expenseDate: json['expense_date'],
      description: json['description'],
      amount: json['amount'].toDouble(),
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'expense_date': expenseDate,
      'description': description,
      'amount': amount,
    };
  }
}