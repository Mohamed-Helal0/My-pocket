import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseList extends StatelessWidget {
  final List<Expense> expenses;
  const ExpenseList({super.key, required this.expenses});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        final e = expenses[index];
        return ListTile(
          title: Text(e.amount.toString()),
          subtitle: Text(e.categoryId),
          trailing: Text(e.paymentMethod),
        );
      },
    );
  }
}
