enum TransactionType { income, expense }

class TransactionModel {
  final String title;
  final double amount;
  final TransactionType type;
  final DateTime date;

  TransactionModel({
    required this.title,
    required this.amount,
    required this.type,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
        'title': title,
        'amount': amount,
        'type': type.index,
        'date': date.toIso8601String(),
      };

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      title: map['title'],
      amount: (map['amount'] as num).toDouble(),
      type: TransactionType.values[map['type']],
      date: DateTime.parse(map['date']),
    );
  }
}
