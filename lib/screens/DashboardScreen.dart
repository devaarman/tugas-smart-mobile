import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/providers.dart';
import 'SalesScreen.dart';
import 'ExpensesScreen.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BusinessProvider>().fetchDashboardSummary();
    });
  }
  final List<Map<String, dynamic>> menuItems = [
    {'title': 'Penjualan', 'icon': Icons.shopping_cart},
    {'title': 'Pengeluaran', 'icon': Icons.money_off},
    {'title': 'Pemakaian Stok', 'icon': Icons.inventory},
    {'title': 'Stok Opname', 'icon': Icons.checklist},
    {'title': 'Barang / Jasa', 'icon': Icons.business},
    {'title': 'Supplier', 'icon': Icons.people},
    {'title': 'Laporan', 'icon': Icons.report},
    {'title': 'Pengaturan', 'icon': Icons.settings},
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<BusinessProvider>(
      builder: (context, businessProvider, child) {
        final omzet = businessProvider.totalOmzet ?? 0;
        if (businessProvider.error != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to load summary: ${businessProvider.error}')),
            );
            businessProvider.clearError();
          });
        }
        return Scaffold(
          appBar: AppBar(
            title: Text('November 2025 - Total Omzet: Rp. ${omzet.toStringAsFixed(0)}'),
          ),
          body: GridView.count(
            crossAxisCount: 2,
            children: menuItems.map((item) {
              return Card(
                child: InkWell(
                  onTap: () {
                    if (item['title'] == 'Penjualan') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SalesScreen()),
                      );
                    } else if (item['title'] == 'Pengeluaran') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ExpensesScreen()),
                      );
                    }
                    // Others do nothing
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(item['icon'], size: 50),
                      Text(item['title']),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}