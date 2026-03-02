class Expense {
  final String id;
  final String categoryId;
  final double amount;
  final DateTime date;
  final String paymentMethod;
  final String? note;

  Expense({
    required this.id,
    required this.categoryId,
    required this.amount,
    required this.date,
    required this.paymentMethod,
    this.note,
  });

  factory Expense.fromMap(String id, Map<String, dynamic> data) {
    return Expense(
      id: id,
      categoryId: data['categoryId'],
      amount: (data['amount'] as num).toDouble(),
      date: (data['date'] as Timestamp).toDate(),
      paymentMethod: data['paymentMethod'],
      note: data['note'],
    );
  }

  Map<String, dynamic> toMap() => {
        'categoryId': categoryId,
        'amount': amount,
        'date': date,
        'paymentMethod': paymentMethod,
        'note': note,
      };
}
