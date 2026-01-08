import 'package:flutter/material.dart';
import 'add_customer_screen.dart';
import '../models/customer.dart';
import '../widgets/customer_card.dart';
import 'customer_detail_screen.dart';
import '../services/db_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Customer> customers = [];

  @override
  void initState() {
    super.initState();
    customers = DbService.customers;
  }

  void refresh() {
    setState(() {
      customers = DbService.customers;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vendor Credit Notebook")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: customers.length,
        itemBuilder: (context, index) {
          final c = customers[index];
          return CustomerCard(
            customer: c,
            onTap: () async {
              await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => CustomerDetailScreen(customer: c)));
              refresh();
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.person_add),
        onPressed: () async {
          await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddCustomerScreen()));
          refresh();
        },
      ),
    );
  }
}
