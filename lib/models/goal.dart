class Goal {
  final String id;
  final String title;
  final double targetAmount;
  final DateTime dueDate;
  final List<String> expenseIds;

  Goal({
    required this.id,
    required this.title,
    required this.targetAmount,
    required this.dueDate,
    this.expenseIds = const [],
  });

  factory Goal.fromMap(String id, Map<String, dynamic> data) {
    return Goal(
      id: id,
      title: data['title'],
      targetAmount: (data['targetAmount'] as num).toDouble(),
      dueDate: (data['dueDate'] as Timestamp).toDate(),
      expenseIds:
          List<String>.from(data['expenseIds'] ?? const []),
    );
  }

  Map<String, dynamic> toMap() => {
        'title': title,
        'targetAmount': targetAmount,
        'dueDate': dueDate,
        'expenseIds': expenseIds,
      };
}
