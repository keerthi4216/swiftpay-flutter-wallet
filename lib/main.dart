import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/send_money_screen.dart';
import 'screens/bank_transfer_screen.dart';
import 'screens/mobile_recharge_screen.dart';
import 'screens/bill_payment_screen.dart';
import 'screens/cash_withdrawal_screen.dart';
import 'screens/transaction_history_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/scan_pay_screen.dart';

void main() => runApp(const WalletApp());

class WalletApp extends StatelessWidget {
  const WalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SwiftPay',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/home': (_) => const HomeScreen(),
        '/send': (_) => const SendMoneyScreen(),
        '/bank': (_) => const BankTransferScreen(),
        '/recharge': (_) => const MobileRechargeScreen(),
        '/bill': (_) => const BillPaymentScreen(),
        '/withdraw': (_) => const CashWithdrawalScreen(),
        '/history': (_) => const TransactionHistoryScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/scan': (_) => const ScanPayScreen(),
      },
    );
  }
}