import 'dart:ui';

import 'package:flutter/material.dart';
<<<<<<< Updated upstream
import 'package:lottie/lottie.dart';
import 'api_service.dart';
import 'models.dart';
=======
import 'package:flutter/services.dart';

import 'login.dart';
import 'password_validation.dart';
import 'password_requirements.dart';
>>>>>>> Stashed changes

class SchoolRegisterScreen extends StatefulWidget {
  const SchoolRegisterScreen({super.key});

  @override
  State<SchoolRegisterScreen> createState() => _SchoolRegisterScreenState();
}

class _SchoolRegisterScreenState extends State<SchoolRegisterScreen>
    with TickerProviderStateMixin {
<<<<<<< Updated upstream
  bool agreeToTerms = false;
=======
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

>>>>>>> Stashed changes
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  bool isLoading = false;

  String? selectedCourse;
<<<<<<< Updated upstream
  final List<String> courseOptions = [
    '1-р курс',
    '2-р курс',
    '3-р курс',
    '4-р курс'
  ];

=======
>>>>>>> Stashed changes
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

<<<<<<< Updated upstream
  final TextEditingController _customDepartmentController =
      TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _studentCodeController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  late final AnimationController _lottieController;

  // 🍷 Wine Color Palette кодууд[cite: 7]
  static const Color wine1 = Color(0xFFA2304F);
  static const Color wine2 = Color(0xFF8D1538);
  static const Color wine3 = Color(0xFF790222);
  static const Color wine4 = Color(0xFF5E011C);
  static const Color wine5 = Color(0xFF3F0112);

  static const Color darkText = Color(0xFF2D3748);
  static const Color inputBorderColor = Color(0xFFE2E8F0);

=======
>>>>>>> Stashed changes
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
<<<<<<< Updated upstream
    _lottieController.dispose();
    _customDepartmentController.dispose();
    _lastNameController.dispose();
    _firstNameController.dispose();
    _studentCodeController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _submitRegistration() async {
    final lastName = _lastNameController.text.trim();
    final firstName = _firstNameController.text.trim();
    final studentCode = _studentCodeController.text.trim();
    final phoneNumber = _phoneController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final department = selectedDepartment == 'Бусад'
        ? _customDepartmentController.text.trim()
        : selectedDepartment ?? '';

    if (lastName.isEmpty ||
        firstName.isEmpty ||
        studentCode.isEmpty ||
        phoneNumber.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        selectedCourse == null ||
        department.isEmpty) {
      _showMessage('Бүх талбарыг бөглөнө үү');
      return;
    }
    if (password.length < 8) {
      _showMessage('Нууц үг хамгийн багадаа 8 тэмдэгт байна');
      return;
    }
    if (password != _confirmPasswordController.text) {
      _showMessage('Нууц үг таарахгүй байна');
      return;
    }
    if (!agreeToTerms) {
      _showMessage('Үйлчилгээний нөхцөлийг зөвшөөрнө үү');
      return;
    }
    if (isLoading) return;

    setState(() => isLoading = true);
    try {
      await app.registerStudent(
        lastName: lastName,
        firstName: firstName,
        studentCode: studentCode,
        phoneNumber: phoneNumber,
        email: email,
        password: password,
        course: selectedCourse!,
        department: department,
      );
      if (!mounted) return;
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
=======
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

  void _register() {
    if (!_formKey.currentState!.validate()) {
      _snailMascotKey.currentState?.showRegistrationReaction(success: false);
      return;
    }
>>>>>>> Stashed changes

    _snailMascotKey.currentState?.showRegistrationReaction(success: true);

<<<<<<< Updated upstream
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24.0, vertical: 18.0),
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
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Нэвтрэх / Бүртгүүлэх шилжих Toggle товч
                        _buildAuthToggle(isLogin: false),
                        const SizedBox(height: 16),

                        // 1. Овог болон Нэр
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel('Овог'),
                                  const SizedBox(height: 4),
                                  _buildTextField(
                                      hintText: 'Овог',
                                      icon: Icons.person_outline_rounded,
                                      controller: _lastNameController),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel('Нэр'),
                                  const SizedBox(height: 4),
                                  _buildTextField(
                                      hintText: 'Нэр',
                                      icon: Icons.person_outline_rounded,
                                      controller: _firstNameController),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // 2. Оюутны код
                        _buildLabel('Оюутны код'),
                        const SizedBox(height: 4),
                        _buildTextField(
                            hintText: 'Оюутны кодоо оруулна уу',
                            icon: Icons.badge_outlined,
                            controller: _studentCodeController),
                        const SizedBox(height: 12),

                        _buildLabel('Утасны дугаар'),
                        const SizedBox(height: 4),
                        _buildTextField(
                          hintText: 'Утасны дугаараа оруулна уу',
                          icon: Icons.phone_outlined,
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 12),

                        // 3. И-мэйл хаяг
                        _buildLabel('И-мэйл хаяг'),
                        const SizedBox(height: 4),
                        _buildTextField(
                          hintText: 'name@example.com',
                          icon: Icons.alternate_email_rounded,
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 12),

                        // 4. Курс & Тэнхим
                        Row(
                          children: [
                            Expanded(
                              flex: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel('Курс'),
                                  const SizedBox(height: 4),
                                  _buildDropdown(
                                    hintText: 'Сонгох',
                                    value: selectedCourse,
                                    items: courseOptions,
                                    onChanged: (val) =>
                                        setState(() => selectedCourse = val),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              flex: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel('Тэнхим'),
                                  const SizedBox(height: 4),
                                  _buildDropdown(
                                    hintText: 'Тэнхим сонгох',
                                    value: selectedDepartment,
                                    items: departmentOptions,
                                    onChanged: (val) => setState(
                                        () => selectedDepartment = val),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // Хэрэв "Бусад" сонгогдвол гарч ирэх TextField
                        if (selectedDepartment == 'Бусад') ...[
                          const SizedBox(height: 12),
                          _buildLabel('Бусад тэнхимийн нэр'),
                          const SizedBox(height: 4),
                          TextField(
                            controller: _customDepartmentController,
                            style:
                                const TextStyle(fontSize: 13, color: darkText),
                            decoration: InputDecoration(
                              hintText: 'Тэнхимийн нэрээ бичнэ үү',
                              hintStyle: const TextStyle(
                                  color: Colors.black38, fontSize: 12),
                              prefixIcon: const Icon(Icons.edit_outlined,
                                  color: wine2, size: 18),
                              filled: true,
                              fillColor: const Color(0xFFF8FAFC),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: const BorderSide(
                                    color: inputBorderColor, width: 1.2),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: const BorderSide(
                                    color: inputBorderColor, width: 1.2),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide:
                                    const BorderSide(color: wine2, width: 1.5),
                              ),
                            ),
                          ),
                        ],

                        const SizedBox(height: 12),

                        // 5. Нууц үг
                        _buildLabel('Нууц үг'),
                        const SizedBox(height: 4),
                        _buildTextField(
                          hintText: 'Нууц үгээ оруулна уу',
                          icon: Icons.lock_outline_rounded,
                          controller: _passwordController,
                          isPassword: true,
                          obscureText: obscurePassword,
                          onTogglePassword: () {
                            setState(() {
                              obscurePassword = !obscurePassword;
                            });
                          },
                        ),
                        const SizedBox(height: 12),

                        // 6. Нууц үг давтах
                        _buildLabel('Нууц үг давтах'),
                        const SizedBox(height: 4),
                        _buildTextField(
                          hintText: 'Нууц үгээ дахин оруулна уу',
                          icon: Icons.lock_outline_rounded,
                          controller: _confirmPasswordController,
                          isPassword: true,
                          obscureText: obscureConfirmPassword,
                          onTogglePassword: () {
                            setState(() {
                              obscureConfirmPassword = !obscureConfirmPassword;
                            });
                          },
                        ),
                        const SizedBox(height: 12),

                        // Үйлчилгээний нөхцөл Checkbox
                        Row(
                          children: [
                            SizedBox(
                              height: 20,
                              width: 20,
                              child: Checkbox(
                                value: agreeToTerms,
                                activeColor: wine2,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5)),
                                onChanged: (value) {
                                  setState(() {
                                    agreeToTerms = value ?? false;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'Үйлчилгээний нөхцөлийг зөвшөөрч байна',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: darkText,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),

                        // БҮРТГҮҮЛЭХ Товчлуур
                        Container(
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                                colors: [wine1, wine2, wine3]),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: wine2.withValues(alpha: 0.4),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            onPressed: isLoading ? null : _submitRegistration,
                            child: isLoading
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(
                                    'БҮРТГҮҮЛЭХ',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
=======
    final department = selectedDepartment == 'Бусад'
        ? customDepartmentController.text.trim()
        : selectedDepartment;

    // Backend / Firebase холболтыг энд хийнэ.
    _showMessage('Мэдээлэл амжилттай шалгагдлаа!');

    debugPrint('Овог: ${surnameController.text}');
    debugPrint('Нэр: ${nameController.text}');
    debugPrint('Оюутны код: ${studentCodeController.text}');
    debugPrint('Утасны дугаар: ${phoneController.text}');
    debugPrint('Имэйл: ${emailController.text}');
    debugPrint('Курс: $selectedCourse');
    debugPrint('Тэнхим: $department');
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
>>>>>>> Stashed changes
      ),
    );
  }

<<<<<<< Updated upstream
  // Segmented Toggle Товчлуур
  Widget _buildAuthToggle({required bool isLogin}) {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: wine1.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                alignment: Alignment.center,
                child: const Text(
                  'Нэвтрэх',
                  style: TextStyle(
                      fontSize: 14, fontWeight: FontWeight.bold, color: wine3),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {},
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [wine1, wine2, wine3]),
                  borderRadius: BorderRadius.circular(26),
                  boxShadow: [
                    BoxShadow(
                      color: wine2.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Бүртгүүлэх',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
=======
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
                position:
                    Tween<Offset>(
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
                                                  FilteringTextInputFormatter.allow(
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
                                                  hint: 'Тэнхимийн нэрээ бичнэ үү',
                                                  icon: Icons.edit_outlined,
                                                  controller:
                                                      customDepartmentController,
                                                ),
                                              ],

                                              const SizedBox(height: 20),

                                              // НУУЦ ҮГ
                                              _buildTextField(
                                                label: 'Нууц үг',
                                                hint: '8-20 тэмдэгт, том/жижиг үсэг, тоо',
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
                                                hint: 'Нууц үгээ дахин оруулна уу',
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
>>>>>>> Stashed changes
              ),
            ),
          ),
        ],
      ),
    );
  }

<<<<<<< Updated upstream
  Widget _buildLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
          fontSize: 12, fontWeight: FontWeight.bold, color: darkText),
=======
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
>>>>>>> Stashed changes
    );
  }

  // TEXT FIELD
  Widget _buildTextField({
    required String label,
    String? hint,
    required IconData icon,
<<<<<<< Updated upstream
    TextEditingController? controller,
=======
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
>>>>>>> Stashed changes
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onTogglePassword,
    String? Function(String?)? validator,
    List<TextInputFormatter>? inputFormatters,
  }) {
<<<<<<< Updated upstream
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: inputBorderColor, width: 1.2),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 13, color: darkText),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.black38, fontSize: 12),
          prefixIcon: Icon(icon, color: wine2, size: 18),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    obscureText
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: wine2,
                    size: 18,
                  ),
                  onPressed: onTogglePassword,
                )
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
=======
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
>>>>>>> Stashed changes
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: controller,
          onChanged: (_) => _validateOnChange(),
          keyboardType: keyboardType,
          obscureText: obscureText,
          inputFormatters: inputFormatters,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator:
              validator ??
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
<<<<<<< Updated upstream
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: inputBorderColor, width: 1.2),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: DropdownButtonFormField<String>(
        initialValue: value,
        isExpanded: true,
        hint: Text(
          hintText,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Colors.black38, fontSize: 12),
=======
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
>>>>>>> Stashed changes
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
        onPressed: _register,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
          ),
        ),
        child: const Row(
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
            Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 19),
          ],
        ),
      ),
    );
  }
}
