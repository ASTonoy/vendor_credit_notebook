import '../models/customer.dart';
import '../models/transaction.dart';

class DbService {
  static final List<Customer> customers = [];
  static final List<Transaction> transactions = [];

  static void addCustomer(Customer customer) => customers.add(customer);

  static void addTransaction(Transaction transaction) =>
      transactions.add(transaction);

  static void updateTrustScore(int customerId) {
    final customer =
        customers.firstWhere((c) => c.id == customerId, orElse: () => customers[0]);
    final txCount =
        transactions.where((t) => t.customerId == customerId).length;
    customer.trustScore = txCount.toDouble();
  }
}
