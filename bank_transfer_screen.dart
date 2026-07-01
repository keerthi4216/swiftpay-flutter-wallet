import 'package:flutter/material.dart';
import 'custom_button.dart';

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
      appBar: AppBar(
        title: const Text("Bank Transfer"),
        backgroundColor: const Color(0xFF1E1B4B),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _form,
          child: Column(
            children: [
              const SizedBox(height: 10),
              TextFormField(
                controller: _name,
                decoration: InputDecoration(
                  labelText: "Account Holder Name",
                  prefixIcon: const Icon(Icons.person),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (v) =>
                    v!.isEmpty ? "Account holder name is required" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _accNumber,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Account Number",
                  prefixIcon: const Icon(Icons.account_balance),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (v) =>
                    v!.isEmpty ? "Account number is required" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _ifsc,
                decoration: InputDecoration(
                  labelText: "IFSC Code",
                  prefixIcon: const Icon(Icons.code),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (v) =>
                    v!.isEmpty ? "IFSC code is required" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amount,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Amount (₹)",
                  prefixIcon: const Icon(Icons.currency_rupee),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (v) {
                  if (v!.isEmpty) return "Amount is required";
                  if (double.tryParse(v) == null || double.parse(v) <= 0) {
                    return "Amount must be greater than zero";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              CustomButton(
                label: "Transfer Now",
                onTap: () {
                  if (_form.currentState!.validate()) {
                    _showSuccessDialog(
                      "₹${_amount.text} transferred to ${_name.text} successfully!",
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Success'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}