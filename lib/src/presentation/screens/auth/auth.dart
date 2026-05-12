// Auth screen — V6 modal-style login design.
//
// Full-screen navy gradient background with a centered white card
// containing the Login / Register tabs, OTP step, and forgot-password
// flow. The AuthController state machine (login/signup/OTP/forgotStep)
// drives which subform is rendered. Backend wiring is unchanged.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/presentation/controller/auth/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class Auth extends StatelessWidget {
  Auth({super.key});

  final controller = Get.put(AuthController());

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final otpController = TextEditingController();

  final forgotEmailController = TextEditingController();
  final forgotOtpController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.navy, Color(0xFF2C3E68)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              child: Container(
                width: 420,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadii.lg),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 60,
                      color: Colors.black.withValues(alpha: 0.25),
                      offset: const Offset(0, 16),
                    ),
                  ],
                ),
                child: Obx(() => _body()),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _body() {
    if (controller.forgotStep.value != ForgotStep.none) {
      return _forgotPasswordBody();
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _brandRow(),
        const SizedBox(height: 18),
        Text(
          'Welcome to EmpowerED',
          style: GoogleFonts.outfit(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Save your progress & track your rank improvement',
          style: GoogleFonts.outfit(fontSize: 13, color: AppColors.gray),
        ),
        const SizedBox(height: 20),
        Row(children: [_tab('Login', true), _tab('Register', false)]),
        const SizedBox(height: 20),
        if (controller.isLogin.value) ...[
          _input('Email or Mobile Number', controller: emailController),
          const SizedBox(height: 12),
          _input('Password', controller: passwordController, isPassword: true),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: controller.openForgotPassword,
              child: Text(
                'Forgot Password?',
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: AppColors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          _primaryButton(
            label: 'Login to Dashboard →',
            loading: controller.isLoading.value,
            onTap: () => controller.loginUser(
              email: emailController.text,
              password: passwordController.text,
            ),
          ),
        ] else if (!controller.isOtpStep.value) ...[
          _input('Full Name', controller: nameController),
          const SizedBox(height: 12),
          _input('Email', controller: emailController),
          const SizedBox(height: 12),
          _input('Mobile Number', controller: mobileController),
          const SizedBox(height: 12),
          _input('Password', controller: passwordController, isPassword: true),
          const SizedBox(height: 18),
          _primaryButton(
            label: 'Create Account →',
            loading: controller.isLoading.value,
            onTap: () => controller.requestOtp(
              name: nameController.text,
              email: emailController.text,
              mobile: mobileController.text,
              password: passwordController.text,
            ),
          ),
        ] else ...[
          Text(
            'Enter OTP sent to ${emailController.text}',
            style: GoogleFonts.outfit(fontSize: 13, color: AppColors.gray),
          ),
          const SizedBox(height: 16),
          _input('Enter OTP', controller: otpController),
          const SizedBox(height: 18),
          _primaryButton(
            label: 'Verify OTP →',
            loading: controller.isLoading.value,
            onTap: () => controller.verifyOtp(
              otp: otpController.text,
              email: emailController.text,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: GestureDetector(
              onTap: () => controller.isOtpStep.value = false,
              child: Text(
                'Edit Details',
                style: GoogleFonts.outfit(fontSize: 13, color: AppColors.gray),
              ),
            ),
          ),
        ],
        const SizedBox(height: 14),
        Center(
          child: Text(
            'Takes less than 30 seconds · No spam',
            style: GoogleFonts.outfit(fontSize: 11, color: AppColors.gray),
          ),
        ),
      ],
    );
  }

  Widget _forgotPasswordBody() {
    final isEmailStep = controller.forgotStep.value == ForgotStep.enterEmail;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            controller.closeForgotPassword();
            forgotEmailController.clear();
            forgotOtpController.clear();
            newPasswordController.clear();
            confirmPasswordController.clear();
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 14,
                color: AppColors.navy,
              ),
              const SizedBox(width: 4),
              Text(
                'Back to Login',
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: AppColors.navy,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          isEmailStep ? 'Forgot Password' : 'Reset Password',
          style: GoogleFonts.outfit(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          isEmailStep
              ? 'Enter your registered email to receive a reset OTP'
              : 'Enter the OTP sent to ${forgotEmailController.text} and set your new password',
          style: GoogleFonts.outfit(fontSize: 13, color: AppColors.gray),
        ),
        const SizedBox(height: 24),
        if (isEmailStep) ...[
          _input('Registered Email', controller: forgotEmailController),
          const SizedBox(height: 18),
          _primaryButton(
            label: 'Send OTP →',
            loading: controller.isLoading.value,
            onTap: () => controller.forgotpassword(
              email: forgotEmailController.text.trim(),
            ),
          ),
        ] else ...[
          _input('Enter OTP', controller: forgotOtpController),
          const SizedBox(height: 12),
          _input(
            'New Password',
            controller: newPasswordController,
            isPassword: true,
          ),
          const SizedBox(height: 12),
          _input(
            'Confirm Password',
            controller: confirmPasswordController,
            isPassword: true,
          ),
          const SizedBox(height: 18),
          _primaryButton(
            label: 'Reset Password →',
            loading: controller.isLoading.value,
            onTap: () {
              final otp = forgotOtpController.text.trim();
              final newPass = newPasswordController.text;
              final confirmPass = confirmPasswordController.text;
              if (otp.isEmpty || newPass.isEmpty || confirmPass.isEmpty) return;
              if (newPass != confirmPass) {
                Fluttertoast.showToast(
                  msg: 'Passwords do not match',
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.CENTER,
                  timeInSecForIosWeb: 3,
                  backgroundColor: AppColors.navyDark,
                  textColor: Colors.white,
                  fontSize: 14.0,
                  webPosition: 'center',
                  webBgColor: '#D72638',
                  webShowClose: true,
                );
                return;
              }
              controller.verifyNewPassword(
                newpasswrd: newPass,
                otp: otp,
                email: forgotEmailController.text.trim(),
              );
            },
          ),
          const SizedBox(height: 12),
          Center(
            child: GestureDetector(
              onTap: () => controller.forgotpassword(
                email: forgotEmailController.text.trim(),
              ),
              child: Text(
                'Resend OTP',
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: AppColors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _brandRow() {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.red,
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          alignment: Alignment.center,
          child: Text(
            'E',
            style: GoogleFonts.playfairDisplay(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              height: 1,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'EmpowerED',
          style: GoogleFonts.playfairDisplay(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: AppColors.navy,
          ),
        ),
      ],
    );
  }

  Widget _tab(String text, bool isLoginTab) {
    final isActive = controller.isLogin.value == isLoginTab;
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.switchTab(isLoginTab),
        child: Column(
          children: [
            Text(
              text,
              style: GoogleFonts.outfit(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: isActive ? AppColors.red : AppColors.navy,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 2,
              color: isActive ? AppColors.red : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }

  Widget _input(
    String hint, {
    bool isPassword = false,
    required TextEditingController controller,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: GoogleFonts.outfit(fontSize: 14, color: AppColors.navy),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.outfit(fontSize: 14, color: AppColors.gray),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: BorderSide(
            color: AppColors.navy.withValues(alpha: 0.1),
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: const BorderSide(color: AppColors.red, width: 1.5),
        ),
      ),
    );
  }

  Widget _primaryButton({
    required String label,
    required bool loading,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: loading ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.red,
          disabledBackgroundColor: AppColors.red.withValues(alpha: 0.7),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          elevation: 0,
        ),
        child: loading
            ? const SizedBox(
                height: 18,
                width: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                label,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }
}
