class Transaction {
  final String id, name, date, time, status;
  final double amount;
  final bool isCredit;

  Transaction({
    required this.id,
    required this.name,
    required this.date,
    required this.time,
    required this.amount,
    required this.isCredit,
    required this.status,
  });
}