import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/providers.dart';
import '../components/custom_card.dart';
import '../constants.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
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
          backgroundColor: const Color.fromARGB(255, 93, 166, 229),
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
              ? const Center(child: CircularProgressIndicator())
              : expensesProvider.expenses.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.account_balance_wallet, size: 64, color: Colors.grey),
                          const SizedBox(height: 16),
                          const Text('Tidak ada data pengeluaran'),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () => context.read<ExpensesProvider>().fetchExpenses(),
                            child: const Text('Refresh'),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: expensesProvider.expenses.length,
                      itemBuilder: (context, index) {
                        final expense = expensesProvider.expenses[index];
                        return CustomCard(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            children: [
                              Icon(Icons.receipt, size: 40, color: professionalBlue),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      expense.description ?? 'No description',
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Amount: Rp. ${expense.amount.toStringAsFixed(0)}',
                                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                        color: professionalBlue,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                            ],
                          ),
                        );
                      },
                    ),
        );
      },
    );
  }
}