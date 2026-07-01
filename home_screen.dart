import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'dummy_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final txns = DummyData.transactions.take(3).toList();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Good morning,",
                          style: TextStyle(
                              color: Colors.grey[600], fontSize: 14)),
                      Text(
                        DummyData.userName.split(" ")[0],
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/profile'),
                    child: CircleAvatar(
                      backgroundColor: AppTheme.primary,
                      child: Text(
                        DummyData.userName[0],
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  hintText: "Search transactions, payees...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E1B4B), Color(0xFF4A3AFF)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Wallet Balance",
                        style: TextStyle(
                            color: Colors.white60, fontSize: 14)),
                    const SizedBox(height: 8),
                    Text(
                      "₹${DummyData.walletBalance.toStringAsFixed(2)}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(Icons.circle,
                            size: 8, color: AppTheme.secondary),
                        const SizedBox(width: 6),
                        Text(
                          "KYC ${DummyData.kycStatus}",
                          style: const TextStyle(
                              color: Colors.white60, fontSize: 12),
                        ),
                        const Spacer(),
                        const Text(
                          "••••  ••••  4521",
                          style: TextStyle(
                              color: Colors.white70, letterSpacing: 2),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text("Quick Actions",
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: [
                  _actionItem(context, Icons.qr_code_scanner,
                      "Scan & Pay", '/scan', const Color(0xFF7C3AED)),
                  _actionItem(context, Icons.send,
                      "Send Money", '/send', const Color(0xFF2563EB)),
                  _actionItem(context, Icons.account_balance,
                      "Bank Transfer", '/bank', const Color(0xFF059669)),
                  _actionItem(context, Icons.smartphone,
                      "Recharge", '/recharge', const Color(0xFFD97706)),
                  _actionItem(context, Icons.receipt_long,
                      "Bill Pay", '/bill', const Color(0xFFDC2626)),
                  _actionItem(context, Icons.local_atm,
                      "Withdraw", '/withdraw', const Color(0xFF7C3AED)),
                  _actionItem(context, Icons.history,
                      "History", '/history', const Color(0xFF2563EB)),
                  _actionItem(context, Icons.person,
                      "Profile", '/profile', const Color(0xFF059669)),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Recent Transactions",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600)),
                  TextButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/history'),
                    child: const Text("See all"),
                  ),
                ],
              ),
              ...txns.map((t) => _txnTile(t)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionItem(BuildContext ctx, IconData icon, String label,
      String route, Color color) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(ctx, route),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 10, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _txnTile(dynamic t) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: t.isCredit
                ? const Color(0xFFE8FFF5)
                : const Color(0xFFFFF1F0),
            child: Icon(
              t.isCredit ? Icons.arrow_downward : Icons.arrow_upward,
              color: t.isCredit ? AppTheme.secondary : Colors.red,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.name,
                    style:
                        const TextStyle(fontWeight: FontWeight.w600)),
                Text(
                  "${t.date} • ${t.time}",
                  style: TextStyle(
                      color: Colors.grey[500], fontSize: 12),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "${t.isCredit ? '+' : '-'}₹${t.amount.toStringAsFixed(0)}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: t.isCredit ? AppTheme.secondary : Colors.red,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: t.status == "Success"
                      ? const Color(0xFFE8FFF5)
                      : t.status == "Pending"
                          ? const Color(0xFFFFF8E1)
                          : const Color(0xFFFFF1F0),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  t.status,
                  style: TextStyle(
                    fontSize: 10,
                    color: t.status == "Success"
                        ? AppTheme.secondary
                        : t.status == "Pending"
                            ? Colors.orange
                            : Colors.red,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}