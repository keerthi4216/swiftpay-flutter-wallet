import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String pin = "";
  String error = "";
  bool isLoading = false;
  String loadingText = "";

  void onKey(String val) {
    if (pin.length < 4) {
      setState(() { pin += val; error = ""; });
    }
    if (pin.length == 4) _validatePin();
  }

  void onDelete() {
    if (pin.isNotEmpty) {
      setState(() => pin = pin.substring(0, pin.length - 1));
    }
  }

  void _validatePin() {
    if (pin == DummyData.mpin) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      setState(() { error = "Incorrect MPIN. Hint: 1234"; pin = ""; });
    }
  }

  void _biometricLogin(String type) async {
    setState(() {
      isLoading = true;
      loadingText = type == "fingerprint"
          ? "Scanning fingerprint..."
          : "Recognizing face...";
    });
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.cardGradient),
        child: SafeArea(
          child: isLoading
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const CircularProgressIndicator(
                          color: AppTheme.secondary,
                          strokeWidth: 3,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(loadingText,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 16)),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    children: [
                      const SizedBox(height: 50),
                      // Logo
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primary.withOpacity(0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.account_balance_wallet_rounded,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "SwiftPay",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.secondary.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: AppTheme.secondary.withOpacity(0.4)),
                        ),
                        child: const Text(
                          "Secure • Fast • Simple",
                          style: TextStyle(
                              color: AppTheme.secondary, fontSize: 12),
                        ),
                      ),
                      const SizedBox(height: 50),
                      // Biometric options
                      Row(
                        children: [
                          Expanded(
                            child: _biometricCard(
                              Icons.fingerprint,
                              "Fingerprint",
                              "Touch sensor",
                              () => _biometricLogin("fingerprint"),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _biometricCard(
                              Icons.face_retouching_natural,
                              "Face ID",
                              "Look at camera",
                              () => _biometricLogin("face"),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 36),
                      Row(children: [
                        Expanded(
                            child: Divider(color: Colors.white.withOpacity(0.2))),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text("or use MPIN",
                              style: TextStyle(
                                  color: Colors.white.withOpacity(0.5),
                                  fontSize: 13)),
                        ),
                        Expanded(
                            child: Divider(color: Colors.white.withOpacity(0.2))),
                      ]),
                      const SizedBox(height: 32),
                      // PIN dots
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(4, (i) {
                          final filled = i < pin.length;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            width: filled ? 20 : 16,
                            height: filled ? 20 : 16,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: filled
                                  ? AppTheme.secondary
                                  : Colors.transparent,
                              border: Border.all(
                                color: filled
                                    ? AppTheme.secondary
                                    : Colors.white38,
                                width: 2,
                              ),
                            ),
                          );
                        }),
                      ),
                      if (error.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppTheme.error.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: AppTheme.error.withOpacity(0.3)),
                          ),
                          child: Text(error,
                              style: const TextStyle(
                                  color: AppTheme.error, fontSize: 13)),
                        ),
                      ],
                      const SizedBox(height: 32),
                      // Keypad
                      ..._buildKeypad(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  Widget _biometricCard(
      IconData icon, String title, String subtitle, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(18),
          border:
              Border.all(color: Colors.white.withOpacity(0.15), width: 1),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppTheme.secondary, size: 36),
            const SizedBox(height: 8),
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14)),
            Text(subtitle,
                style: TextStyle(
                    color: Colors.white.withOpacity(0.5), fontSize: 11)),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildKeypad() {
    final keys = [
      ["1", "2", "3"],
      ["4", "5", "6"],
      ["7", "8", "9"],
      ["", "0", "⌫"],
    ];
    return keys.map((row) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: row.map((k) => GestureDetector(
          onTap: k == "" ? null : k == "⌫" ? onDelete : () => onKey(k),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 100),
            width: 75,
            height: 62,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: k.isEmpty
                  ? Colors.transparent
                  : Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: k.isEmpty
                  ? null
                  : Border.all(
                      color: Colors.white.withOpacity(0.1), width: 1),
            ),
            alignment: Alignment.center,
            child: k == "⌫"
                ? const Icon(Icons.backspace_outlined,
                    color: Colors.white70, size: 22)
                : Text(k,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w400)),
          ),
        )).toList(),
      ),
    )).toList();
  }
}