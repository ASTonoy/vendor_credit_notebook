import 'package:flutter/material.dart';
import '../models/customer.dart';
import '../models/transaction.dart';
import '../services/db_service.dart';

class CustomerDetailScreen extends StatefulWidget {
  final Customer customer;
  const CustomerDetailScreen({super.key, required this.customer});

  @override
  State<CustomerDetailScreen> createState() => _CustomerDetailScreenState();
}

class _CustomerDetailScreenState extends State<CustomerDetailScreen> {
  final amountController = TextEditingController();
  final notesController = TextEditingController();

  void addTransaction() {
    final value = double.tryParse(amountController.text);
    if (value == null) return;

    DbService.addTransaction(Transaction(
      id: DbService.transactions.isEmpty
          ? 1
          : DbService.transactions.last.id + 1,
      customerId: widget.customer.id,
      amount: value,
      date: DateTime.now(),
      notes: notesController.text,
    ));

    DbService.updateTrustScore(widget.customer.id);

    amountController.clear();
    notesController.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final transactions = DbService.transactions
        .where((t) => t.customerId == widget.customer.id)
        .toList();

    double balance = transactions.fold(0.0, (sum, t) => sum + t.amount);

    return Scaffold(
      appBar: AppBar(title: Text(widget.customer.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Balance: $balance", style: const TextStyle(fontSize: 20)),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: "Credit (+) / Payment (-)"),
            ),
            TextField(
              controller: notesController,
              decoration: const InputDecoration(labelText: "Notes"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: addTransaction,
              child: const Text("Add Transaction"),
            ),
            const SizedBox(height: 20),
            const Text("Transactions", style: TextStyle(fontSize: 18)),
            Expanded(
              child: ListView.builder(
                itemCount: transactions.length,
                itemBuilder: (_, i) {
                  final t = transactions[i];
                  return ListTile(
                    title: Text("${t.amount}"),
                    subtitle: Text(t.notes),
                    trailing: Text(
                        "${t.date.day}/${t.date.month}/${t.date.year}"),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
