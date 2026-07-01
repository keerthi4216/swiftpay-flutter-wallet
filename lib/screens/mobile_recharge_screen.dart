import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/success_dialog.dart';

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
  int? _selectedPlan;

  final List<Map<String, dynamic>> operators = [
    {"name": "Airtel", "color": const Color(0xFFE8002D)},
    {"name": "Jio", "color": const Color(0xFF0A4FD6)},
    {"name": "Vi", "color": const Color(0xFFD6007F)},
    {"name": "BSNL", "color": const Color(0xFF2E8B57)},
  ];

  final List<Map<String, dynamic>> plans = [
    {"amount": "149", "validity": "28 days", "data": "1GB/day"},
    {"amount": "299", "validity": "28 days", "data": "2GB/day"},
    {"amount": "449", "validity": "56 days", "data": "2GB/day"},
    {"amount": "599", "validity": "84 days", "data": "2GB/day"},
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
                const Text("Mobile Recharge",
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
              child: Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Phone field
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
                      child: TextFormField(
                        controller: _phone,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: "Mobile Number",
                          prefixIcon: Icon(Icons.phone_rounded,
                              color: AppTheme.primary),
                        ),
                        validator: (v) {
                          if (v!.isEmpty) return "Mobile number required";
                          if (v.length < 10) return "Enter valid number";
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Operator selection
                    const Text("Select Operator",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: AppTheme.textDark)),
                    const SizedBox(height: 12),
                    Row(
                      children: operators.map((op) {
                        final isSelected = _selectedOperator == op["name"];
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(
                                () => _selectedOperator = op["name"]),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 14),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? (op["color"] as Color)
                                        .withOpacity(0.15)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: isSelected
                                      ? op["color"] as Color
                                      : Colors.grey.shade200,
                                  width: isSelected ? 2 : 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.04),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                op["name"] as String,
                                style: TextStyle(
                                  color: isSelected
                                      ? op["color"] as Color
                                      : AppTheme.textGrey,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    if (_selectedOperator == null)
                      const Padding(
                        padding: EdgeInsets.only(top: 6),
                        child: Text("Please select an operator",
                            style: TextStyle(
                                color: AppTheme.error, fontSize: 12)),
                      ),
                    const SizedBox(height: 20),
                    // Popular plans
                    const Text("Popular Plans",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: AppTheme.textDark)),
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.6,
                      ),
                      itemCount: plans.length,
                      itemBuilder: (_, i) {
                        final plan = plans[i];
                        final isSelected = _selectedPlan == i;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedPlan = i;
                              _amount.text = plan["amount"]!;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: isSelected
                                  ? AppTheme.primaryGradient
                                  : null,
                              color:
                                  isSelected ? null : Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.transparent
                                    : Colors.grey.shade200,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "₹${plan["amount"]}",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected
                                        ? Colors.white
                                        : AppTheme.textDark,
                                  ),
                                ),
                                Text(
                                  plan["data"]!,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isSelected
                                        ? Colors.white70
                                        : AppTheme.textGrey,
                                  ),
                                ),
                                Text(
                                  plan["validity"]!,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: isSelected
                                        ? Colors.white60
                                        : AppTheme.textGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    // Amount field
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
                      child: TextFormField(
                        controller: _amount,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: "Or enter custom amount (₹)",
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
                    ),
                    const SizedBox(height: 24),
                    CustomButton(
                      label: "Recharge Now",
                      icon: Icons.bolt_rounded,
                      onTap: () {
                        if (_selectedOperator == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content:
                                    Text("Please select an operator")),
                          );
                          return;
                        }
                        if (_form.currentState!.validate()) {
                          showSuccessDialog(
                            context,
                            "₹${_amount.text} recharge for ${_phone.text} via $_selectedOperator done!",
                          );
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}