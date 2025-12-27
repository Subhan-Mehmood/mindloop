import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_routes.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isUsernameHovered = false;
  bool _isEmailHovered = false;
  bool _isPasswordHovered = false;
  bool _isSignupHovered = false;
  bool _isLoginHovered = false;
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(left: 32, right: 32), // Keep horizontal padding
          child: Column(
            children: [
              const SizedBox(height: 60),
              Center( // Center the image
                child: Image.asset(
                  'assets/images/image 38.png',
                  width: 174,
                  height: 199,
                ),
              ),
              const SizedBox(height: 48),
              Center( // Center the text container
                child: Container(
                  width: 329,
                  child: Text(
                    'Loopy Likes New Learners!',
                    style: AppFonts.Sub1.copyWith(
                      color: AppColors.blueDark,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Center(child: _buildUsernameSection()), // Center each section
              const SizedBox(height: 16),
              Center(child: _buildEmailSection()), // Center each section
              const SizedBox(height: 16),
              Center(child: _buildPasswordSection()), // Center each section
              const SizedBox(height: 24),
              Center( // Center the button
                child: CustomButton(
                  text: 'Signup',
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.signup);
                  },
                  width: 329,
                  height: 40,
                  style: ButtonStyle (
                    backgroundColor: AppColors.blueNormal,
                    hoverBackgroundColor: AppColors.blueNormal,
                    disabledBackgroundColor: AppColors.blueNormal,
                    borderColor: AppColors.blueNormalActive,
                    hoverBorderColor: AppColors.blueNormalActive,
                    disabledBorderColor: AppColors.blueNormalActive,
                    textColor: AppColors.greyDarker,
                    hoverTextColor: AppColors.greyDarker,
                    disabledTextColor: AppColors.greyDarker,
                  ),
                ),
              ),

              const SizedBox(height: 24),
              // Divider with Text
              Center(child: _buildDividerWithText()), // Center the divider

              const SizedBox(height: 24),

              Center( // Center the button
                child: CustomButton(
                  text: 'Login',
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.login);
                  },
                  width: 329,
                  height: 40,
                  style: ButtonStyle (
                    backgroundColor: AppColors.blueLight,
                    hoverBackgroundColor: AppColors.blueLight,
                    disabledBackgroundColor: AppColors.blueLight,
                    borderColor: AppColors.blueNormal,
                    hoverBorderColor: AppColors.blueNormal,
                    disabledBorderColor: AppColors.blueNormal,
                    textColor: AppColors.blueDark,
                    hoverTextColor: AppColors.blueDark,
                    disabledTextColor: AppColors.blueDark,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUsernameSection() {
    return Container(
      width: 329, // Fixed width
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Username',
            style: AppFonts.LabelH.copyWith(
              color: AppColors.greyDarker,
            ),
          ),
          const SizedBox(height: 8),
          MouseRegion(
            onEnter: (_) => setState(() => _isUsernameHovered = true),
            onExit: (_) => setState(() => _isUsernameHovered = false),
            child: Container(
              width: 329,
              height: 40,
              decoration: BoxDecoration(
                color: _isUsernameHovered ? AppColors.greyLight : AppColors.greyLight,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isUsernameHovered ? AppColors.greyLight : AppColors.greyLight,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 12),
                  Image.asset(
                    'assets/icons/Icons-user.png',
                    width: 24,
                    height: 24,
                    color: AppColors.greyDarker,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TextField(
                        controller: _usernameController,
                        style: AppFonts.B1.copyWith(
                          color: AppColors.greyDarker,
                        ),
                        decoration: InputDecoration(
                          hintText: 'write your new username here...',
                          hintStyle: AppFonts.B1.copyWith(
                            color: AppColors.greyDark,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.only(bottom: 2),
                          isDense: true,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailSection() {
    return Container(
      width: 329, // Fixed width
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Email',
            style: AppFonts.LabelH.copyWith(
              color: AppColors.greyDarker,
            ),
          ),
          const SizedBox(height: 8),
          MouseRegion(
            onEnter: (_) => setState(() => _isEmailHovered = true),
            onExit: (_) => setState(() => _isEmailHovered = false),
            child: Container(
              width: 329,
              height: 40,
              decoration: BoxDecoration(
                color: _isEmailHovered ? AppColors.greyLight : AppColors.greyLight,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isEmailHovered ? AppColors.greyLight : AppColors.greyLight,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 12),
                  Image.asset(
                    'assets/icons/Icon-mail.png',
                    width: 24,
                    height: 24,
                    color: AppColors.greyDarker,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TextField(
                        controller: _emailController,
                        style: AppFonts.B1.copyWith(
                          color: AppColors.greyDarker,
                        ),
                        decoration: InputDecoration(
                          hintText: 'write your email here...',
                          hintStyle: AppFonts.B1.copyWith(
                            color: AppColors.greyDark,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.only(bottom: 2),
                          isDense: true,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordSection() {
    return Container(
      width: 329, // Fixed width
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Password',
            style: AppFonts.LabelH.copyWith(
              color: AppColors.greyDarker,
            ),
          ),
          const SizedBox(height: 8),
          MouseRegion(
            onEnter: (_) => setState(() => _isPasswordHovered = true),
            onExit: (_) => setState(() => _isPasswordHovered = false),
            child: Container(
              width: 329,
              height: 40,
              decoration: BoxDecoration(
                color: _isPasswordHovered ? AppColors.greyLight : AppColors.greyLight,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isPasswordHovered ? AppColors.greyLight : AppColors.greyLight,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 12),
                  Image.asset(
                    'assets/icons/Icon-lock-password.png',
                    width: 24,
                    height: 24,
                    color: AppColors.greyDarker,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _passwordController,
                      obscureText: _obscureText,
                      style: AppFonts.B1.copyWith(
                        color: AppColors.greyDarker,
                      ),
                      decoration: InputDecoration(
                        hintText: 'write your password here...',
                        hintStyle: AppFonts.B1.copyWith(
                          color: AppColors.greyDark,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        suffixIcon: IconButton(
                          icon: _obscureText
                              ? Image.asset(
                            'assets/icons/view.png',
                            color: AppColors.greyNormal,
                            width: 20,
                            height: 20,
                          )
                              : Image.asset(
                            'assets/icons/view-off.png',
                            color: AppColors.greyNormal,
                            width: 20,
                            height: 20,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureText = !_obscureText;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDividerWithText() {
    return SizedBox(
      width: 329,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              height: 1,
              color: AppColors.greyNormal,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "already have an account?",
              style: AppFonts.Label.copyWith(
                color: AppColors.greyDark,
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              color: AppColors.greyNormal,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}