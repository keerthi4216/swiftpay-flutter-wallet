import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/success_dialog.dart';

class BankTransferScreen extends StatefulWidget {
  const BankTransferScreen({super.key});
  @override
  State<BankTransferScreen> createState() => _BankTransferScreenState();
}

class _BankTransferScreenState extends State<BankTransferScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _accNumber = TextEditingController();
  final _ifsc = TextEditingController();
  final _amount = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 56, 20, 24),
            decoration: const BoxDecoration(
              gradient: AppTheme.cardGradient,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: Colors.white, size: 18),
                  ),
                ),
                const SizedBox(width: 14),
                const Text("Bank Transfer",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Form(
                  key: _form,
                  child: Column(
                    children: [
                      _bankInfoCard(),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _name,
                        decoration: const InputDecoration(
                          labelText: "Account Holder Name",
                          prefixIcon: Icon(Icons.person_rounded,
                              color: AppTheme.primary),
                        ),
                        validator: (v) => v!.isEmpty
                            ? "Account holder name is required"
                            : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _accNumber,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: "Account Number",
                          prefixIcon: Icon(Icons.account_balance_rounded,
                              color: AppTheme.primary),
                        ),
                        validator: (v) => v!.isEmpty
                            ? "Account number is required"
                            : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _ifsc,
                        textCapitalization: TextCapitalization.characters,
                        decoration: const InputDecoration(
                          labelText: "IFSC Code",
                          prefixIcon: Icon(Icons.code_rounded,
                              color: AppTheme.primary),
                        ),
                        validator: (v) =>
                            v!.isEmpty ? "IFSC code is required" : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _amount,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: "Amount (₹)",
                          prefixIcon: Icon(Icons.currency_rupee,
                              color: AppTheme.primary),
                        ),
                        validator: (v) {
                          if (v!.isEmpty) return "Amount is required";
                          if (double.tryParse(v) == null ||
                              double.parse(v) <= 0)
                            return "Amount must be greater than zero";
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                      CustomButton(
                        label: "Transfer Now",
                        icon: Icons.account_balance_rounded,
                        onTap: () {
                          if (_form.currentState!.validate()) {
                            showSuccessDialog(
                              context,
                              "₹${_amount.text} transferred to ${_name.text} successfully!",
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bankInfoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.account_balance_rounded,
                color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("NEFT / IMPS / RTGS",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15)),
              Text("Transfer to any bank account",
                  style:
                      TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}