class Transaction {
  final int id;
  final int customerId;
  final double amount; // + = credit, - = payment
  final DateTime date;
  final String notes;

  Transaction({
    required this.id,
    required this.customerId,
    required this.amount,
    required this.date,
    this.notes = "",
  });
}
