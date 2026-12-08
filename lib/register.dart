import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'api_service.dart';
import 'login.dart';
import 'models.dart';
import 'password_validation.dart';
import 'password_requirements.dart';

class SchoolRegisterScreen extends StatefulWidget {
  const SchoolRegisterScreen({super.key});

  @override
  State<SchoolRegisterScreen> createState() => _SchoolRegisterScreenState();
}

class _SchoolRegisterScreenState extends State<SchoolRegisterScreen>
    with TickerProviderStateMixin {
  static const Color kInk = Color(0xFF35131E);
  static const Color kDeep = Color(0xFF541D30);
  static const Color kDark = Color(0xFF70263F);
  static const Color kPri = Color(0xFF8D1538);
  static const Color kAcc = Color(0xFFA34C68);
  static const Color kSoft = Color(0xFFFBE9EE);

  static const Color wine1 = kPri;
  static const Color wine2 = kDark;
  static const Color wine3 = kDeep;
  static const Color wine4 = kInk;
  static const Color darkText = kInk;
  static const Color mutedText = kAcc;
  static const Color background = kSoft;
  static const Color pageBlush = kSoft;

  final _formKey = GlobalKey<FormState>();
  final _snailMascotKey = GlobalKey<AnimatedSnailMascotState>();

  final surnameController = TextEditingController();
  final nameController = TextEditingController();
  final studentCodeController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final customDepartmentController = TextEditingController();

  late final AnimationController _animationController;

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  bool isLoading = false;

  String? selectedCourse;
  String? selectedDepartment;

  final List<String> courseOptions = [
    '1-р курс',
    '2-р курс',
    '3-р курс',
    '4-р курс',
  ];

  final List<String> departmentOptions = [
    'Програм хангамж',
    'Мэдээллийн систем',
    'Санхүү, банк',
    'Маркетинг',
    'НББ',
    'Логистик',
    'Бусад',
  ];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();

    surnameController.dispose();
    nameController.dispose();
    studentCodeController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    customDepartmentController.dispose();

    super.dispose();
  }

  Future<void> _register() async {
    if (isLoading) return;
    if (!_formKey.currentState!.validate()) {
      _snailMascotKey.currentState?.showRegistrationReaction(success: false);
      return;
    }

    final department = selectedDepartment == 'Бусад'
        ? customDepartmentController.text.trim()
        : selectedDepartment ?? '';
    if (selectedCourse == null || department.isEmpty) {
      _snailMascotKey.currentState?.showRegistrationReaction(success: false);
      _showMessage('Бүх талбарыг бөглөнө үү');
      return;
    }

    setState(() => isLoading = true);
    try {
      await app.registerStudent(
        lastName: surnameController.text.trim(),
        firstName: nameController.text.trim(),
        studentCode: studentCodeController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        course: selectedCourse!,
        department: department,
      );
      if (!mounted) return;
      _snailMascotKey.currentState?.showRegistrationReaction(success: true);
      _showMessage('Амжилттай бүртгэгдлээ. Одоо нэвтэрнэ үү.');
      Navigator.pop(context);
    } on ApiException catch (error) {
      if (mounted) _showMessage(error.message);
    } on Exception catch (error) {
      if (mounted) _showMessage('Сервертэй холбогдож чадсангүй: $error');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _validateOnChange() {
    if (_formKey.currentState == null) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _formKey.currentState?.validate();
    });
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: wine3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: pageBlush,
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [wine4, wine1, pageBlush],
                stops: [0.0, 0.38, 1.0],
              ),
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
            child: FadeTransition(
              opacity: _animationController,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.04),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: _animationController,
                    curve: Curves.easeOutCubic,
                  ),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned.fill(
                            top: 122,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Center(
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 420,
                                  ),
                                  child: SizedBox.expand(
                                    child: Container(
                                      clipBehavior: Clip.antiAlias,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(34),
                                        border: Border.all(
                                          color: kSoft,
                                          width: 1.2,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: kPri.withValues(alpha: 0.13),
                                            blurRadius: 34,
                                            offset: const Offset(0, 16),
                                          ),
                                          BoxShadow(
                                            color: Colors.black.withValues(
                                              alpha: 0.18,
                                            ),
                                            blurRadius: 26,
                                            offset: const Offset(0, 12),
                                          ),
                                        ],
                                      ),
                                      child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        keyboardDismissBehavior:
                                            ScrollViewKeyboardDismissBehavior
                                                .onDrag,
                                        padding: EdgeInsets.fromLTRB(
                                          22,
                                          28,
                                          22,
                                          MediaQuery.viewInsetsOf(context)
                                                  .bottom +
                                              26,
                                        ),
                                        child: Form(
                                          key: _formKey,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              _buildAuthToggle(),
                                              const SizedBox(height: 28),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: _buildTextField(
                                                      label: 'Овог',
                                                      hint: 'Овог',
                                                      icon:
                                                          Icons.person_outline,
                                                      controller:
                                                          surnameController,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 12),
                                                  Expanded(
                                                    child: _buildTextField(
                                                      label: 'Нэр',
                                                      hint: 'Нэр',
                                                      icon:
                                                          Icons.person_outline,
                                                      controller:
                                                          nameController,
                                                    ),
                                                  ),
                                                ],
                                              ),

                                              const SizedBox(height: 20),

                                              // ОЮУТНЫ КОД
                                              _buildTextField(
                                                label: 'Оюутны код',
                                                hint: 'Жишээ: sw24d000',
                                                icon: Icons.badge_outlined,
                                                controller:
                                                    studentCodeController,
                                                keyboardType:
                                                    TextInputType.text,
                                                inputFormatters: [
                                                  LengthLimitingTextInputFormatter(
                                                    10,
                                                  ),
                                                  FilteringTextInputFormatter
                                                      .allow(
                                                    RegExp(r'[a-zA-Z0-9]'),
                                                  ),
                                                ],
                                                validator: (value) {
                                                  if (value == null ||
                                                      value.trim().isEmpty) {
                                                    return 'Оюутны кодоо оруулна уу';
                                                  }

                                                  if (!RegExp(
                                                    r'^[a-zA-Z0-9]{1,10}$',
                                                  ).hasMatch(value.trim())) {
                                                    return '10 хүртэл англи үсэг, тоо оруулна уу';
                                                  }

                                                  return null;
                                                },
                                              ),

                                              const SizedBox(height: 20),

                                              _buildTextField(
                                                label: 'Утасны дугаар',
                                                hint: 'Утасны дугаар',
                                                icon: Icons.phone_outlined,
                                                controller: phoneController,
                                                keyboardType:
                                                    TextInputType.phone,
                                                inputFormatters: [
                                                  FilteringTextInputFormatter
                                                      .digitsOnly,
                                                  LengthLimitingTextInputFormatter(
                                                    8,
                                                  ),
                                                ],
                                              ),

                                              const SizedBox(height: 20),

                                              // И-МЭЙЛ
                                              _buildTextField(
                                                label: 'И-мэйл хаяг',
                                                hint: 'name@example.com',
                                                icon: Icons
                                                    .alternate_email_rounded,
                                                controller: emailController,
                                                keyboardType:
                                                    TextInputType.emailAddress,
                                                validator: (value) {
                                                  if (value == null ||
                                                      value.trim().isEmpty) {
                                                    return 'И-мэйл хаягаа оруулна уу';
                                                  }

                                                  if (!RegExp(
                                                    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                                                  ).hasMatch(value.trim())) {
                                                    return 'И-мэйл хаяг буруу байна';
                                                  }

                                                  return null;
                                                },
                                              ),

                                              const SizedBox(height: 20),

                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    flex: 4,
                                                    child: _buildDropdown(
                                                      label: 'Курс',
                                                      hint: 'Сонгох',
                                                      value: selectedCourse,
                                                      items: courseOptions,
                                                      icon:
                                                          Icons.layers_outlined,
                                                      onChanged: (value) {
                                                        setState(() {
                                                          selectedCourse =
                                                              value;
                                                        });
                                                        _validateOnChange();
                                                      },
                                                    ),
                                                  ),
                                                  const SizedBox(width: 12),
                                                  Expanded(
                                                    flex: 6,
                                                    child: _buildDropdown(
                                                      label: 'Тэнхим',
                                                      hint: 'Сонгох',
                                                      value: selectedDepartment,
                                                      items: departmentOptions,
                                                      icon: Icons
                                                          .account_tree_outlined,
                                                      onChanged: (value) {
                                                        setState(() {
                                                          selectedDepartment =
                                                              value;

                                                          if (value !=
                                                              'Бусад') {
                                                            customDepartmentController
                                                                .clear();
                                                          }
                                                        });
                                                        _validateOnChange();
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),

                                              if (selectedDepartment ==
                                                  'Бусад') ...[
                                                const SizedBox(height: 20),
                                                _buildTextField(
                                                  label: 'Бусад тэнхимийн нэр',
                                                  hint:
                                                      'Тэнхимийн нэрээ бичнэ үү',
                                                  icon: Icons.edit_outlined,
                                                  controller:
                                                      customDepartmentController,
                                                ),
                                              ],

                                              const SizedBox(height: 20),

                                              // НУУЦ ҮГ
                                              _buildTextField(
                                                label: 'Нууц үг',
                                                hint:
                                                    '8-20 тэмдэгт, том/жижиг үсэг, тоо',
                                                icon:
                                                    Icons.lock_outline_rounded,
                                                controller: passwordController,
                                                inputFormatters: [
                                                  LengthLimitingTextInputFormatter(
                                                    20,
                                                  ),
                                                ],
                                                isPassword: true,
                                                obscureText: obscurePassword,
                                                onTogglePassword: () {
                                                  setState(() {
                                                    obscurePassword =
                                                        !obscurePassword;
                                                  });
                                                },
                                                validator: validateNewPassword,
                                              ),

                                              const SizedBox(height: 12),
                                              PasswordRequirements(
                                                controller: passwordController,
                                                activeColor: kPri,
                                                textColor: darkText,
                                                mutedColor: kAcc,
                                              ),
                                              const SizedBox(height: 20),

                                              // НУУЦ ҮГ ДАВТАХ
                                              _buildTextField(
                                                label: 'Нууц үг давтах',
                                                hint:
                                                    'Нууц үгээ дахин оруулна уу',
                                                icon:
                                                    Icons.lock_outline_rounded,
                                                controller:
                                                    confirmPasswordController,
                                                inputFormatters: [
                                                  LengthLimitingTextInputFormatter(
                                                    20,
                                                  ),
                                                ],
                                                isPassword: true,
                                                obscureText:
                                                    obscureConfirmPassword,
                                                onTogglePassword: () {
                                                  setState(() {
                                                    obscureConfirmPassword =
                                                        !obscureConfirmPassword;
                                                  });
                                                },
                                                validator: (value) {
                                                  if (value == null ||
                                                      value.isEmpty) {
                                                    return 'Нууц үгээ дахин оруулна уу';
                                                  }

                                                  if (value !=
                                                      passwordController.text) {
                                                    return 'Нууц үг таарахгүй байна';
                                                  }

                                                  return null;
                                                },
                                              ),

                                              const SizedBox(height: 8),
                                              PasswordMatchHint(
                                                passwordController:
                                                    passwordController,
                                                confirmationController:
                                                    confirmPasswordController,
                                                activeColor: kPri,
                                                textColor: darkText,
                                                mutedColor: kAcc,
                                              ),
                                              const SizedBox(height: 24),

                                              // БҮРТГҮҮЛЭХ ТОВЧ
                                              _buildRegisterButton(),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 14,
                            left: 0,
                            right: 0,
                            child: Center(child: _buildSnailMascot()),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSnailMascot() => AnimatedSnailMascot(key: _snailMascotKey);

  // LOGIN / REGISTER TOGGLE
  Widget _buildAuthToggle() {
    return Container(
      height: 52,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: kSoft,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: kAcc.withValues(alpha: 0.28)),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
              child: Center(
                child: Text(
                  'Нэвтрэх',
                  style: TextStyle(
                    color: kDeep,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [wine1, wine2]),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: wine1.withValues(alpha: 0.26),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Text(
                'Бүртгүүлэх',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TEXT FIELD
  Widget _buildTextField({
    required String label,
    String? hint,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onTogglePassword,
    String? Function(String?)? validator,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: darkText,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          onChanged: (_) => _validateOnChange(),
          keyboardType: keyboardType,
          obscureText: obscureText,
          inputFormatters: inputFormatters,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: validator ??
              (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Энэ талбарыг бөглөнө үү';
                }
                return null;
              },
          style: const TextStyle(
            fontSize: 13,
            color: darkText,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: mutedText, fontSize: 12),
            prefixIcon: Icon(icon, color: wine1, size: 19),
            suffixIcon: isPassword
                ? IconButton(
                    onPressed: onTogglePassword,
                    icon: Icon(
                      obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: wine1,
                      size: 19,
                    ),
                  )
                : null,
            filled: true,
            fillColor: background,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: kAcc.withValues(alpha: 0.28)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: kAcc.withValues(alpha: 0.28)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: wine1, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: kPri),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: kPri),
            ),
          ),
        ),
      ],
    );
  }

  // DROPDOWN
  Widget _buildDropdown({
    required String label,
    required String hint,
    required String? value,
    required List<String> items,
    required IconData icon,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: darkText,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (value) {
            if (value == null) {
              return 'Сонгоно уу';
            }
            return null;
          },
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: wine1),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: wine1, size: 18),
            filled: true,
            fillColor: background,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: kAcc.withValues(alpha: 0.28)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: kAcc.withValues(alpha: 0.28)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: wine1, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: kPri),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: kPri),
            ),
          ),
          hint: Text(
            hint,
            style: const TextStyle(color: mutedText, fontSize: 12),
          ),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: darkText),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  // REGISTER BUTTON
  Widget _buildRegisterButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [kPri, kDark, kDeep]),
        borderRadius: BorderRadius.circular(17),
        boxShadow: [
          BoxShadow(
            color: wine1.withValues(alpha: 0.28),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : _register,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: Colors.white,
                ),
              )
            : const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'БҮРТГҮҮЛЭХ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.4,
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 19,
                  ),
                ],
              ),
      ),
    );
  }
}
