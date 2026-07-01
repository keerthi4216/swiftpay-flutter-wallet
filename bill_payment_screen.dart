import 'package:flutter/material.dart';
import 'custom_button.dart';
import 'success_dialog.dart';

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
    {"name": "Electricity", "icon": Icons.electric_bolt},
    {"name": "Water", "icon": Icons.water_drop},
    {"name": "Gas", "icon": Icons.local_fire_department},
    {"name": "Broadband", "icon": Icons.wifi},
    {"name": "DTH", "icon": Icons.tv},
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bill Payment"),
        backgroundColor: const Color(0xFF1E1B4B),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Text(
                "Select Bill Type",
                style: TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 90,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: billTypes.length,
                  itemBuilder: (context, index) {
                    final bill = billTypes[index];
                    final isSelected =
                        _selectedBillType == bill["name"];
                    return GestureDetector(
                      onTap: () => setState(
                          () => _selectedBillType = bill["name"]),
                      child: Container(
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF4A3AFF)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF4A3AFF)
                                : Colors.grey.shade200,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              bill["icon"] as IconData,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF4A3AFF),
                              size: 28,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              bill["name"] as String,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: isSelected
                                    ? Colors.white
                                    : Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (_selectedBillType == null)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    "Please select a bill type",
                    style: TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _consumerNumber,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Consumer Number",
                  prefixIcon: const Icon(Icons.numbers),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (v) =>
                    v!.isEmpty ? "Consumer number is required" : null,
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
                label: "Pay Bill",
                onTap: () {
                  if (_selectedBillType == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Please select a bill type")),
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
            ],
          ),
        ),
      ),
    );
  }
}