class PaymentMethod {
  final String id;
  final String name;
  final String icon;

  PaymentMethod({
    required this.id,
    required this.name,
    required this.icon,
  });

  static List<PaymentMethod> getAvailableMethods() {
    return [
      PaymentMethod(id: 'cash', name: 'Tunai', icon: '💵'),
      PaymentMethod(id: 'card', name: 'Kartu Kredit/Debit', icon: '💳'),
      PaymentMethod(id: 'transfer', name: 'Transfer Bank', icon: '🏦'),
      PaymentMethod(id: 'ewallet', name: 'E-Wallet', icon: '📱'),
      PaymentMethod(id: 'qris', name: 'QRIS', icon: '📱'),
    ];
  }
}