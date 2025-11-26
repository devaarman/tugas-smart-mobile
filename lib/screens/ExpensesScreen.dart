import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/providers.dart';

class ExpensesScreen extends StatefulWidget {
  @override
  _ExpensesScreenState createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExpensesProvider>().fetchExpenses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ExpensesProvider>(
      builder: (context, expensesProvider, child) {
        if (expensesProvider.error != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to load expenses: ${expensesProvider.error}')),
            );
            expensesProvider.clearError();
          });
        }
        return Scaffold(
          appBar: AppBar(
            title: Text('Pengeluaran'),
            actions: [
              IconButton(
                icon: Icon(Icons.search),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.add),
                onPressed: () {},
              ),
            ],
          ),
          body: expensesProvider.isLoading
              ? Center(child: CircularProgressIndicator())
              : expensesProvider.expenses.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Tidak ada data'),
                          TextButton(
                            onPressed: () => context.read<ExpensesProvider>().fetchExpenses(),
                            child: Text('Refresh'),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: expensesProvider.expenses.length,
                      itemBuilder: (context, index) {
                        final expense = expensesProvider.expenses[index];
                        return ListTile(
                          title: Text(expense.description ?? 'No description'),
                          subtitle: Text('Amount: Rp. ${expense.amount.toStringAsFixed(0)}'),
                        );
                      },
                    ),
        );
      },
    );
  }
}