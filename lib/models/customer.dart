class Customer {
  final int id;
  final String name;
  final String phone;
  double trustScore;

  Customer({
    required this.id,
    required this.name,
    required this.phone,
    this.trustScore = 0,
  });
}
