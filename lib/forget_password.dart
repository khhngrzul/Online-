import 'dart:ui';

import 'package:flutter/material.dart';
<<<<<<< Updated upstream:lib/forget_password.dart
=======
import 'package:flutter/services.dart';

import 'login.dart';
import 'password_validation.dart';
import 'password_requirements.dart';
>>>>>>> Stashed changes:lib/forgot_password.dart

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  bool _isLoading = false;

  static const Color wine3 = kDeep;
  static const Color darkText = kInk;
  static const Color inputFillColor = kSoft;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _showMessage(String message, {bool isError = true}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? wine3 : const Color(0xFF1E6F50),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> _handleResetPassword() async {
    final identifier = _identifierController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (identifier.isEmpty) {
      _showMessage('И-мэйл хаяг эсвэл утасны дугаараа оруулна уу.');
      return;
    }

    final passwordError = validateNewPassword(password);
    if (passwordError != null) {
      _showMessage(passwordError);
      return;
    }

    if (password != confirmPassword) {
      _showMessage('Шинэ нууц үгүүд хоорондоо таарахгүй байна.');
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Хэрэв AuthService дээр resetPassword метод нэмсэн бол энд дуудна:
      // final res = await AuthService.resetPassword(
      //   identifier: identifier,
      //   newPassword: password,
      // );
      await Future.delayed(const Duration(milliseconds: 600));

      if (!mounted) return;
      _showMessage('Нууц үг амжилттай шинэчлэгдлээ!', isError: false);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SchoolLoginScreen()),
      );
    } catch (_) {
      _showMessage('Нууц үг шинэчлэхэд алдаа гарлаа.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: kSoft,
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [kInk, kPri, kSoft],
                stops: [0, 0.38, 1],
              ),
<<<<<<< Updated upstream:lib/forget_password.dart

              // ================= 2. ДООД ХЭСЭГ (Цагаан карт) =================
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 28.0, vertical: 30.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(36),
                      topRight: Radius.circular(36),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.18),
                        blurRadius: 25,
                        offset: const Offset(0, -5),
=======
            ),
          ),
          Positioned(
            top: -110,
            right: -85,
            child: Container(
              width: 270,
              height: 270,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kAcc.withValues(alpha: 0.18),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 85, sigmaY: 85),
                child: const SizedBox.expand(),
              ),
            ),
          ),
          Positioned(
            bottom: 30,
            left: -100,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kAcc.withValues(alpha: 0.12),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
                child: const SizedBox.expand(),
              ),
            ),
          ),
          Positioned(
            top: 92,
            left: screenWidth * 0.24,
            child: const Icon(Icons.auto_awesome, color: kAcc, size: 17),
          ),
          Positioned(
            top: 104,
            right: screenWidth * 0.2,
            child: const Icon(Icons.auto_awesome, color: kAcc, size: 15),
          ),
          SafeArea(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(
                16,
                24,
                16,
                MediaQuery.viewInsetsOf(context).bottom + 24,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 108),
                        child: _buildResetCard(),
                      ),
                      const Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: Center(child: AnimatedSnailMascot()),
>>>>>>> Stashed changes:lib/forgot_password.dart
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

  Widget _buildResetCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(34),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(22, 28, 22, 26),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(34),
          border: Border.all(color: kSoft, width: 1.2),
          boxShadow: [
            BoxShadow(
              color: kPri.withValues(alpha: 0.13),
              blurRadius: 34,
              offset: const Offset(0, 16),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 26,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Шинэ нууц үг үүсгэх',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: darkText,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Бүртгэлтэй и-мэйл эсвэл утасны дугаар болон шинэ нууц үгээ оруулна уу.',
              style: TextStyle(fontSize: 13, color: kAcc, height: 1.4),
            ),
            const SizedBox(height: 22),
            _buildLabel('И-мэйл / Утасны дугаар'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _identifierController,
              hintText: 'name@example.com эсвэл 9911xxxx',
              icon: Icons.person_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 20),
            _buildLabel('Шинэ нууц үг'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _passwordController,
              hintText: '8-20 тэмдэгт, том/жижиг үсэг, тоо',
              icon: Icons.lock_outline_rounded,
              inputFormatters: [LengthLimitingTextInputFormatter(20)],
              isPassword: true,
              obscureText: obscurePassword,
              textInputAction: TextInputAction.next,
              onTogglePassword: () {
                setState(() {
                  obscurePassword = !obscurePassword;
                });
              },
            ),
            const SizedBox(height: 12),
            PasswordRequirements(
              controller: _passwordController,
              activeColor: kPri,
              textColor: darkText,
              mutedColor: kAcc,
            ),
            const SizedBox(height: 20),
            _buildLabel('Нууц үг баталгаажуулах'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _confirmPasswordController,
              hintText: 'Шинэ нууц үгээ давтан оруулна уу',
              icon: Icons.lock_outline_rounded,
              inputFormatters: [LengthLimitingTextInputFormatter(20)],
              isPassword: true,
              obscureText: obscureConfirmPassword,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _handleResetPassword(),
              onTogglePassword: () {
                setState(() {
                  obscureConfirmPassword = !obscureConfirmPassword;
                });
              },
            ),
            const SizedBox(height: 8),
            PasswordMatchHint(
              passwordController: _passwordController,
              confirmationController: _confirmPasswordController,
              activeColor: kPri,
              textColor: darkText,
              mutedColor: kAcc,
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [kPri, kDark, kDeep]),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: kPri.withValues(alpha: 0.28),
                    blurRadius: 18,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: const StadiumBorder(),
                ),
                onPressed: _isLoading ? null : _handleResetPassword,
                child: _isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.4,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'НУУЦ ҮГ ШИНЭЧЛЭХ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
<<<<<<< Updated upstream:lib/forget_password.dart
                        const SizedBox(height: 16),

                        // 3. Шинэ нууц үг давтах
                        _buildLabel('Нууц үг баталгаажуулах'),
                        const SizedBox(height: 6),
                        _buildTextField(
                          hintText: 'Шинэ нууц үгээ давтан оруулна уу',
                          icon: Icons.lock_outline_rounded,
                          isPassword: true,
                          obscureText: obscureConfirmPassword,
                          onTogglePassword: () {
                            setState(() {
                              obscureConfirmPassword = !obscureConfirmPassword;
                            });
                          },
                        ),
                        const SizedBox(height: 30),

                        // Нууц үг шинэчлэх товч (Wine Gradient)
                        Container(
                          width: double.infinity,
                          height: 52,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                                colors: [wine1, wine2, wine3]),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: wine2.withValues(alpha: 0.4),
                                blurRadius: 12,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {
                              // Нууц үг шинэчлэх логик
                            },
                            child: const Text(
                              'НУУЦ ҮГ ШИНЭЧЛЭХ',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Нэвтрэх хэсэг рүү буцах холбоос
                        Center(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: const Text(
                              'Нэвтрэх хэсэг рүү буцах',
                              style: TextStyle(
                                color: wine2,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
=======
                      ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                onPressed: _isLoading
                    ? null
                    : () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SchoolLoginScreen(),
                          ),
                        );
                      },
                child: const Text(
                  'Нэвтрэх хэсэг рүү буцах',
                  style: TextStyle(
                    color: kPri,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
>>>>>>> Stashed changes:lib/forgot_password.dart
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: darkText,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction? textInputAction,
    List<TextInputFormatter>? inputFormatters,
    ValueChanged<String>? onSubmitted,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onTogglePassword,
  }) {
<<<<<<< Updated upstream:lib/forget_password.dart
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: inputBorderColor, width: 1.2),
      ),
      child: TextField(
        obscureText: obscureText,
        style: const TextStyle(fontSize: 13, color: darkText),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.black38, fontSize: 13),
          prefixIcon: Icon(icon, color: wine2, size: 20),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    obscureText
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: wine2,
                    size: 20,
                  ),
                  onPressed: onTogglePassword,
                )
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
=======
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      inputFormatters: inputFormatters,
      onSubmitted: onSubmitted,
      style: const TextStyle(fontSize: 13.5, color: darkText),
      decoration: InputDecoration(
        filled: true,
        fillColor: inputFillColor,
        hintText: hintText,
        hintStyle: const TextStyle(color: kAcc, fontSize: 13),
        prefixIcon: Icon(icon, color: kPri, size: 20),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: kPri,
                  size: 20,
                ),
                onPressed: onTogglePassword,
              )
            : null,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: kAcc.withValues(alpha: 0.28)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: kPri, width: 1.4),
>>>>>>> Stashed changes:lib/forgot_password.dart
        ),
      ),
    );
  }
}
