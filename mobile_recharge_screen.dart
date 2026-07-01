import 'package:flutter/material.dart';
import 'package:wallet_app/widgets/success_dialog.dart';
import 'package:wallet_app/widgets/custom_button.dart';

class MobileRechargeScreen extends StatefulWidget {
  const MobileRechargeScreen({super.key});
  @override
  State<MobileRechargeScreen> createState() => _MobileRechargeScreenState();
}

class _MobileRechargeScreenState extends State<MobileRechargeScreen> {
  final _form = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _amount = TextEditingController();
  String? _selectedOperator;

  final List<String> operators = ["Airtel", "Jio", "Vi", "BSNL", "MTNL"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mobile Recharge"),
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
                controller: _phone,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "Mobile Number",
                  prefixIcon: const Icon(Icons.phone),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (v) {
                  if (v!.isEmpty) return "Mobile number is required";
                  if (v.length < 10) return "Enter a valid mobile number";
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedOperator,
                decoration: InputDecoration(
                  labelText: "Select Operator",
                  prefixIcon: const Icon(Icons.signal_cellular_alt),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: operators
                    .map((op) => DropdownMenuItem(
                          value: op,
                          child: Text(op),
                        ))
                    .toList(),
                onChanged: (val) =>
                    setState(() => _selectedOperator = val),
                validator: (v) =>
                    v == null ? "Please select an operator" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amount,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Recharge Amount (₹)",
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
                label: "Recharge Now",
                onTap: () {
                  if (_form.currentState!.validate()) {
                    showSuccessDialog(
                      context,
                      "₹${_amount.text} recharge for ${_phone.text} via $_selectedOperator successful!",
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
}