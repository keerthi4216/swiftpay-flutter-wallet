import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/success_dialog.dart';

class BillPaymentScreen extends StatefulWidget {
  const BillPaymentScreen({super.key});
  @override
  State<BillPaymentScreen> createState() => _BillPaymentScreenState();
}

class _BillPaymentScreenState extends State<BillPaymentScreen> {
  final _form = GlobalKey<FormState>();
  final _consumerNumber = TextEditingController();
  final _amount = TextEditingController();
  String? _selectedBillType;

  final List<Map<String, dynamic>> billTypes = [
    {"name": "Electricity", "icon": Icons.electric_bolt_rounded, "color": const Color(0xFFF59E0B)},
    {"name": "Water", "icon": Icons.water_drop_rounded, "color": const Color(0xFF3B82F6)},
    {"name": "Gas", "icon": Icons.local_fire_department_rounded, "color": const Color(0xFFEF4444)},
    {"name": "Broadband", "icon": Icons.wifi_rounded, "color": const Color(0xFF8B5CF6)},
    {"name": "DTH", "icon": Icons.tv_rounded, "color": const Color(0xFF10B981)},
    {"name": "Insurance", "icon": Icons.shield_rounded, "color": const Color(0xFF06B6D4)},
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
                const Text("Bill Payment",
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
                    const Text("Select Bill Type",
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
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.1,
                      ),
                      itemCount: billTypes.length,
                      itemBuilder: (_, i) {
                        final bill = billTypes[i];
                        final isSelected =
                            _selectedBillType == bill["name"];
                        final color = bill["color"] as Color;
                        return GestureDetector(
                          onTap: () => setState(
                              () => _selectedBillType = bill["name"]),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? color.withOpacity(0.15)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected
                                    ? color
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
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: color.withOpacity(
                                        isSelected ? 0.2 : 0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    bill["icon"] as IconData,
                                    color: color,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  bill["name"] as String,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.w500,
                                    color: isSelected
                                        ? color
                                        : AppTheme.textDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    if (_selectedBillType == null)
                      const Padding(
                        padding: EdgeInsets.only(top: 6),
                        child: Text("Please select a bill type",
                            style: TextStyle(
                                color: AppTheme.error, fontSize: 12)),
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
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _consumerNumber,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: "Consumer Number",
                              prefixIcon: Icon(Icons.numbers_rounded,
                                  color: AppTheme.primary),
                            ),
                            validator: (v) => v!.isEmpty
                                ? "Consumer number is required"
                                : null,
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
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    CustomButton(
                      label: "Pay Bill",
                      icon: Icons.receipt_long_rounded,
                      onTap: () {
                        if (_selectedBillType == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content:
                                    Text("Please select a bill type")),
                          );
                          return;
                        }
                        if (_form.currentState!.validate()) {
                          showSuccessDialog(
                            context,
                            "$_selectedBillType bill of ₹${_amount.text} paid successfully!",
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