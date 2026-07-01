import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/success_dialog.dart';

class ScanPayScreen extends StatefulWidget {
  const ScanPayScreen({super.key});
  @override
  State<ScanPayScreen> createState() => _ScanPayScreenState();
}

class _ScanPayScreenState extends State<ScanPayScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool isScanned = false;
  final _amount = TextEditingController();
  final _form = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
                const Text("Scan & Pay",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  if (!isScanned) ...[
                    const Text(
                      "Point camera at QR code",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Align the QR code within the frame",
                      style: TextStyle(
                          color: AppTheme.textGrey, fontSize: 13),
                    ),
                    const SizedBox(height: 32),
                    // Scanner frame
                    Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Outer glow
                          Container(
                            width: 260,
                            height: 260,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.primary.withOpacity(0.2),
                                  blurRadius: 30,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                          ),
                          // Scanner box
                          Container(
                            width: 240,
                            height: 240,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: AppTheme.primary.withOpacity(0.3),
                                  width: 2),
                            ),
                            child: Stack(
                              children: [
                                // Corner decorations
                                _corner(top: 0, left: 0),
                                _corner(top: 0, right: 0, flipH: true),
                                _corner(bottom: 0, left: 0, flipV: true),
                                _corner(
                                    bottom: 0,
                                    right: 0,
                                    flipH: true,
                                    flipV: true),
                                // QR icon
                                Center(
                                  child: Icon(
                                    Icons.qr_code_rounded,
                                    size: 100,
                                    color: AppTheme.primary.withOpacity(0.3),
                                  ),
                                ),
                                // Scan line
                                AnimatedBuilder(
                                  animation: _animation,
                                  builder: (_, __) => Positioned(
                                    top: _animation.value * 220,
                                    left: 10,
                                    right: 10,
                                    child: Container(
                                      height: 2,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.transparent,
                                            AppTheme.primary,
                                            AppTheme.secondary,
                                            AppTheme.primary,
                                            Colors.transparent,
                                          ],
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(2),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    CustomButton(
                      label: "Simulate QR Scan",
                      icon: Icons.qr_code_scanner_rounded,
                      onTap: () => setState(() => isScanned = true),
                    ),
                  ],
                  if (isScanned) ...[
                    // Success scan indicator
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: AppTheme.greenGradient,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.secondary.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.qr_code_scanner_rounded,
                          color: Colors.white, size: 36),
                    ),
                    const SizedBox(height: 16),
                    const Text("QR Code Scanned!",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark)),
                    const SizedBox(height: 24),
                    // Merchant info card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            alignment: Alignment.center,
                            child: const Text("S",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(width: 14),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Shop & Save Store",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: AppTheme.textDark)),
                              Text("Merchant ID: MER2026001",
                                  style: TextStyle(
                                      color: AppTheme.textGrey,
                                      fontSize: 12)),
                              Text("UPI Verified ✓",
                                  style: TextStyle(
                                      color: AppTheme.secondary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Amount input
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
                        child: TextFormField(
                          controller: _amount,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textDark),
                          decoration: const InputDecoration(
                            labelText: "Enter Amount",
                            prefixIcon: Icon(Icons.currency_rupee,
                                color: AppTheme.primary, size: 28),
                            labelStyle: TextStyle(
                                color: AppTheme.textGrey, fontSize: 14),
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
                    ),
                    const SizedBox(height: 24),
                    CustomButton(
                      label: "Pay Now",
                      icon: Icons.payment_rounded,
                      onTap: () {
                        if (_form.currentState!.validate()) {
                          showSuccessDialog(
                            context,
                            "₹${_amount.text} paid to Shop & Save Store!",
                          );
                          setState(() {
                            isScanned = false;
                            _amount.clear();
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    CustomButton(
                      label: "Scan Again",
                      isOutlined: true,
                      icon: Icons.refresh_rounded,
                      onTap: () => setState(() {
                        isScanned = false;
                        _amount.clear();
                      }),
                    ),
                  ],
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _corner({
    double? top,
    double? left,
    double? right,
    double? bottom,
    bool flipH = false,
    bool flipV = false,
  }) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.identity()
         ..scale(flipH ? -1.0 : 1.0, flipV ? -1.0 : 1.0),
        child: Container(
          width: 30,
          height: 30,
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: AppTheme.primary, width: 3),
              left: BorderSide(color: AppTheme.primary, width: 3),
            ),
            borderRadius: BorderRadius.only(topLeft: Radius.circular(8)),
          ),
        ),
      ),
    );
  }
}