import 'package:flutter/material.dart';

class PasswordRequirements extends StatelessWidget {
  const PasswordRequirements({
    super.key,
    required this.controller,
    required this.activeColor,
    required this.textColor,
    required this.mutedColor,
  });

  final TextEditingController controller;
  final Color activeColor;
  final Color textColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final password = controller.text;
        final lengthValid = password.length >= 8 && password.length <= 20;
        final hasMixedCase = RegExp(r'(?=.*[A-Z])(?=.*[a-z])')
            .hasMatch(password);
        final containsDigit = RegExp(r'[0-9]').hasMatch(password);
        final checks = [lengthValid, hasMixedCase, containsDigit];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                for (final check in checks)
                  Expanded(
                    child: Container(
                      height: 4,
                      margin: const EdgeInsets.only(right: 6),
                      decoration: BoxDecoration(
                        color: check
                            ? activeColor
                            : mutedColor.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            _PasswordRuleRow(
              text: 'Том, жижиг үсэгтэй 8-20 тэмдэгтэд багтах',
              isMet: lengthValid && hasMixedCase,
              activeColor: activeColor,
              textColor: textColor,
              mutedColor: mutedColor,
            ),
            const SizedBox(height: 8),
            _PasswordRuleRow(
              text: 'Тоо агуулсан байх',
              isMet: containsDigit,
              activeColor: activeColor,
              textColor: textColor,
              mutedColor: mutedColor,
            ),
          ],
        );
      },
    );
  }
}

class PasswordMatchHint extends StatelessWidget {
  const PasswordMatchHint({
    super.key,
    required this.passwordController,
    required this.confirmationController,
    required this.activeColor,
    required this.textColor,
    required this.mutedColor,
  });

  final TextEditingController passwordController;
  final TextEditingController confirmationController;
  final Color activeColor;
  final Color textColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([passwordController, confirmationController]),
      builder: (context, child) {
        final confirmation = confirmationController.text;
        return _PasswordRuleRow(
          text: 'Шинэ нууц үг давтах',
          isMet:
              confirmation.isNotEmpty &&
              confirmation == passwordController.text,
          activeColor: activeColor,
          textColor: textColor,
          mutedColor: mutedColor,
        );
      },
    );
  }
}

class _PasswordRuleRow extends StatelessWidget {
  const _PasswordRuleRow({
    required this.text,
    required this.isMet,
    required this.activeColor,
    required this.textColor,
    required this.mutedColor,
  });

  final String text;
  final bool isMet;
  final Color activeColor;
  final Color textColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          isMet ? Icons.check_box_rounded : Icons.check_box_outline_blank,
          size: 19,
          color: isMet ? activeColor : mutedColor,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 13, height: 1.3, color: textColor),
          ),
        ),
      ],
    );
  }
}
