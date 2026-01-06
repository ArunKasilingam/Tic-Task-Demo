import 'package:flutter/material.dart';
import '../main.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  bool isPasswordVisible = false;

  String countryCode = '+91';
  String flag = '🇮🇳';

  final Color brandColor = const Color(0xFF3F5BE8);

  final List<Map<String, String>> countries = [
    {'code': '+91', 'flag': '🇮🇳'},
    {'code': '+1', 'flag': '🇺🇸'},
    {'code': '+44', 'flag': '🇬🇧'},
    {'code': '+61', 'flag': '🇦🇺'},
    {'code': '+81', 'flag': '🇯🇵'},
  ];

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();
    dobCtrl.text =
        "${now.day.toString().padLeft(2, '0')} / "
        "${now.month.toString().padLeft(2, '0')} / "
        "${now.year}";

    dobCtrl.addListener(_formatDobInput);
  }

  @override
  void dispose() {
    dobCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: appGradient),
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          "Sign Up",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Create an account to continue",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 24),

                        _field("First Name", controller: firstNameCtrl),
                        _field("Last Name", controller: lastNameCtrl),
                        _field("Email", controller: emailCtrl),

                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: TextField(
                            controller: dobCtrl,
                            keyboardType: TextInputType.number,
                            decoration: _inputDecoration(
                              "DD / MM / YYYY",
                              suffix: IconButton(
                                icon: const Icon(Icons.calendar_month),
                                onPressed: _pickDate,
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Row(
                            children: [
                              DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: countryCode,
                                  items: countries.map((c) {
                                    return DropdownMenuItem(
                                      value: c['code'],
                                      child: Text("${c['flag']} ${c['code']}"),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    final selected = countries.firstWhere(
                                        (e) => e['code'] == val);
                                    setState(() {
                                      countryCode = selected['code']!;
                                      flag = selected['flag']!;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  controller: phoneCtrl,
                                  keyboardType: TextInputType.phone,
                                  decoration:
                                      _inputDecoration("Phone Number"),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: TextField(
                            controller: passwordCtrl,
                            obscureText: !isPasswordVisible,
                            decoration: _inputDecoration(
                              "Password (min 8 characters)",
                              suffix: IconButton(
                                icon: Icon(
                                  isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isPasswordVisible = !isPasswordVisible;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: brandColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: _onRegister,
                            child: const Text(
                              "Register",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Already have an account? ",
                              style: TextStyle(fontSize: 13),
                            ),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: brandColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _formatDobInput() {
    String digits = dobCtrl.text.replaceAll(RegExp(r'[^0-9]'), '');

    String day = '';
    String month = '';
    String year = '';

    if (digits.length >= 2) {
      day = digits.substring(0, 2);
      if (int.tryParse(day) != null && int.parse(day) > 31) day = '31';
    } else {
      day = digits;
    }

    if (digits.length >= 4) {
      month = digits.substring(2, 4);
      if (int.tryParse(month) != null && int.parse(month) > 12) month = '12';
    } else if (digits.length > 2) {
      month = digits.substring(2);
    }

    if (digits.length > 4) {
      year = digits.substring(4, digits.length.clamp(4, 8));
    }

    String formatted = day;
    if (digits.length > 2) formatted += ' / $month';
    if (digits.length > 4) formatted += ' / $year';

    dobCtrl.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      helpText: '',
      fieldHintText: '',
      fieldLabelText: '',
    );

    if (picked != null) {
      dobCtrl.text =
          "${picked.day.toString().padLeft(2, '0')} / "
          "${picked.month.toString().padLeft(2, '0')} / "
          "${picked.year}";
    }
  }

  void _onRegister() {
    if (firstNameCtrl.text.isEmpty ||
        lastNameCtrl.text.isEmpty ||
        emailCtrl.text.isEmpty ||
        dobCtrl.text.isEmpty ||
        phoneCtrl.text.isEmpty ||
        passwordCtrl.text.isEmpty) {
      _toast("All fields are required");
      return;
    }

    if (passwordCtrl.text.length < 8) {
      _toast("Minimum 8 characters required");
      return;
    }

    _toast("Registration successful", success: true);
  }

  void _toast(String msg, {bool success = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: success ? Colors.green : Colors.red,
      ),
    );
  }

  Widget _field(String hint, {TextEditingController? controller}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        decoration: _inputDecoration(hint),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, {Widget? suffix}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: Colors.grey.shade400,
        fontSize: 13,
      ),
      filled: true,
      fillColor: const Color(0xFFF5F5F5),
      suffixIcon: suffix,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}
