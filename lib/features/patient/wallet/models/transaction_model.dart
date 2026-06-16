enum TransactionType { add, send, payment }

class TransactionModel {
  final String name;
  final double amount;
  final TransactionType type;
  final DateTime date;
  final String? category;

  TransactionModel({
    required this.name,
    required this.amount,
    required this.type,
    required this.date,
    this.category,
  });


  bool get isIncoming => type == TransactionType.add;

  String get formattedAmount =>
      "${isIncoming ? '+' : '-'}${amount.toStringAsFixed(2)} EGP";
}