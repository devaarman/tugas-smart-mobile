import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/providers.dart';

class SalesScreen extends StatefulWidget {
  @override
  _SalesScreenState createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SalesProvider>().fetchSales();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesProvider>(
      builder: (context, salesProvider, child) {
        if (salesProvider.error != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to load sales: ${salesProvider.error}')),
            );
            salesProvider.clearError();
          });
        }
        return Scaffold(
          appBar: AppBar(
            title: Text('Penjualan'),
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
          body: salesProvider.isLoading
              ? Center(child: CircularProgressIndicator())
              : salesProvider.sales.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Tidak ada data'),
                          TextButton(
                            onPressed: () => context.read<SalesProvider>().fetchSales(),
                            child: Text('Refresh'),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: salesProvider.sales.length,
                      itemBuilder: (context, index) {
                        final sale = salesProvider.sales[index];
                        return ListTile(
                          title: Text('Sale ID: ${sale.id}'),
                          subtitle: Text('Total: Rp. ${sale.totalAmount.toStringAsFixed(0)}'),
                        );
                      },
                    ),
        );
      },
    );
  }
}