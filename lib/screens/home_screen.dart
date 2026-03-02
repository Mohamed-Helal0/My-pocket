import 'package:flutter/material.dart';
import 'add_expense_screen.dart';
import 'categories_screen.dart';
import 'goals_screen.dart';
import 'settings_screen.dart';
import '../widgets/ad_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _navigate(BuildContext context, Widget screen) {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Pocket')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton(
                      onPressed: () => _navigate(context, const AddExpenseScreen()),
                      child: const Text('Add Expense')),
                  ElevatedButton(
                      onPressed: () => _navigate(context, const CategoriesScreen()),
                      child: const Text('Categories')),
                  ElevatedButton(
                      onPressed: () => _navigate(context, const GoalsScreen()),
                      child: const Text('Goals')),
                  ElevatedButton(
                      onPressed: () => _navigate(context, const SettingsScreen()),
                      child: const Text('Settings')),
                ],
              ),
            ),
          ),
          const AdBanner(),
        ],
      ),
    );
  }
}
