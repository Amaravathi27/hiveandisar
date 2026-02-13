import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:supabase_demo/isar/expense.dart';
import 'package:supabase_demo/main.dart';

class ExpenseHomeScreen extends StatefulWidget {
  const ExpenseHomeScreen({super.key});

  @override
  State<ExpenseHomeScreen> createState() => _ExpenseHomeScreenState();
}

class _ExpenseHomeScreenState extends State<ExpenseHomeScreen> {
  final purposeController = TextEditingController();
  final amountController = TextEditingController();

  List<Expense> todayExpense = [];
  double total = 0;

  Future<void> addExpense() async {
    if (purposeController.text.isEmpty || amountController.text.isEmpty) {
      return;
    }

    final expense = Expense()
      ..purpose = purposeController.text
      ..amount = double.parse(amountController.text)
      ..createdAt = DateTime.now().toUtc();

    await isar.writeTxn(() async {
      await isar.expenses.put(expense);
    });

    purposeController.clear();
    amountController.clear();

    loadedTodayExpenses();
  }

  Future<void> loadedTodayExpenses() async {
    final now = DateTime.now();

    final startLocal = DateTime(now.year, now.month, now.day);
    final endLocal = startLocal.add(const Duration(days: 1));

    final startUtc = startLocal.toUtc();
    final endUtc = endLocal.toUtc();

    final data = await isar.expenses
        .filter()
        .createdAtBetween(startUtc, endUtc)
        .findAll();

    double sum = 0;
    for (var e in data) {
      sum += e.amount;
    }

    setState(() {
      todayExpense = data;
      total = sum;
    });
  }

  Future<void> deleteExpenses(int id) async {
    await isar.writeTxn(() async {
      await isar.expenses.delete(id);
    });

    loadedTodayExpenses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Expenses'), backgroundColor: Colors.grey),
      body: Column(
        children: [
          TextFormField(
            controller: purposeController,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              hintText: "Purpose of your spending amount",
              border: OutlineInputBorder(),
            ),
          ),
          TextFormField(
            controller: amountController,
            keyboardType: TextInputType.numberWithOptions(),
            decoration: InputDecoration(
              hintText: "Spending Amount",
              border: OutlineInputBorder(),
            ),
          ),

          ElevatedButton(onPressed: addExpense, child: Text('Add Expense')),
          Text("Today's total Expense : $total"),

          const SizedBox(height: 30),

          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                final expense = todayExpense[index];

                return ListTile(
                  title: Column(
                    children: [
                      Text(expense.purpose),
                      Text("₹ ${expense.amount}"),
                    ],
                  ),
                  trailing: IconButton(
                    onPressed: () => deleteExpenses(expense.id),
                    icon: Icon(Icons.delete_sharp),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
