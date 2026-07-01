import 'package:wallet_app/models/transaction.dart';

class DummyData {
  static const String userName = "Keerthana S";
  static const String userPhone = "+91 98765 43210";
  static const String userEmail = "keerthana@example.com";
  static const double walletBalance = 24580.00;
  static const String kycStatus = "Verified";
  static const String mpin = "1234";

  static List<Transaction> transactions = [
    Transaction(
      id: "TXN001", name: "Raj Kumar",
      date: "28 Jun 2026", time: "10:32 AM",
      amount: 500.0, isCredit: false, status: "Success"),
    Transaction(
      id: "TXN002", name: "Salary Credit",
      date: "25 Jun 2026", time: "09:00 AM",
      amount: 35000.0, isCredit: true, status: "Success"),
    Transaction(
      id: "TXN003", name: "Electricity Bill",
      date: "22 Jun 2026", time: "02:15 PM",
      amount: 1200.0, isCredit: false, status: "Success"),
    Transaction(
      id: "TXN004", name: "Priya Sharma",
      date: "20 Jun 2026", time: "07:45 PM",
      amount: 250.0, isCredit: false, status: "Pending"),
    Transaction(
      id: "TXN005", name: "Refund - Amazon",
      date: "18 Jun 2026", time: "11:00 AM",
      amount: 899.0, isCredit: true, status: "Success"),
    Transaction(
      id: "TXN006", name: "Airtel Recharge",
      date: "15 Jun 2026", time: "04:20 PM",
      amount: 299.0, isCredit: false, status: "Failed"),
  ];
}