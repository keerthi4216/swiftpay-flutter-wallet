import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/success_dialog.dart';

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});
  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  final _form = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _amount = TextEditingController();
  final _remarks = TextEditingController();

  final List<Map<String, String>> _recent = [
    {"name": "Raj Kumar", "phone": "9876543210", "avatar": "R"},
    {"name": "Priya S", "phone": "9123456780", "avatar": "P"},
    {"name": "Arjun M", "phone": "9988776655", "avatar": "A"},
    {"name": "Sneha K", "phone": "9011223344", "avatar": "S"},
  ];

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
                const Text(
                  "Send Money",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Recent",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: AppTheme.textDark)),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 85,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _recent.length,
                      itemBuilder: (_, i) {
                        final r = _recent[i];
                        return GestureDetector(
                          onTap: () => setState(
                              () => _phone.text = r["phone"]!),
                          child: Container(
                            margin: const EdgeInsets.only(right: 14),
                            child: Column(
                              children: [
                                Container(
                                  width: 52,
                                  height: 52,
                                  decoration: BoxDecoration(
                                    gradient: AppTheme.primaryGradient,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(r["avatar"]!,
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18)),
                                ),
                                const SizedBox(height: 6),
                                Text(r["name"]!.split(" ")[0],
                                    style: const TextStyle(
                                        fontSize: 11,
                                        color: AppTheme.textDark,
                                        fontWeight: FontWeight.w500)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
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
                          TextFormField(
                            controller: _phone,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              labelText: "Mobile Number",
                              prefixIcon: Icon(Icons.phone_rounded,
                                  color: AppTheme.primary),
                            ),
                            validator: (v) {
                              if (v!.isEmpty)
                                return "Mobile number is required";
                              if (v.length < 10)
                                return "Enter valid number";
                              return null;
                            },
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
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _remarks,
                            decoration: const InputDecoration(
                              labelText: "Remarks (optional)",
                              prefixIcon: Icon(Icons.note_rounded,
                                  color: AppTheme.primary),
                            ),
                          ),
                          const SizedBox(height: 24),
                          CustomButton(
                            label: "Send Money",
                            icon: Icons.send_rounded,
                            onTap: () {
                              if (_form.currentState!.validate()) {
                                showSuccessDialog(
                                  context,
                                  "₹${_amount.text} sent to ${_phone.text} successfully!",
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}