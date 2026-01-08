import 'package:flutter/material.dart';
import '../models/customer.dart';
import '../services/db_service.dart';

class AddCustomerScreen extends StatefulWidget {
  const AddCustomerScreen({super.key});

  @override
  State<AddCustomerScreen> createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends State<AddCustomerScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  void saveCustomer() {
    if (nameController.text.isEmpty) return;

    final id = DbService.customers.isEmpty
        ? 1
        : DbService.customers.last.id + 1;

    DbService.addCustomer(Customer(
      id: id,
      name: nameController.text,
      phone: phoneController.text,
    ));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Customer")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: "Phone"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveCustomer,
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}
