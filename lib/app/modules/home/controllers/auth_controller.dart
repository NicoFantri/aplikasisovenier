// lib/app/modules/auth/controllers/auth_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  // Form keys
  final loginFormKey = GlobalKey<FormState>();
  final registerFormKey = GlobalKey<FormState>();
  final forgotPasswordFormKey = GlobalKey<FormState>();

  // Login controllers
  late TextEditingController loginEmailController;
  late TextEditingController loginPasswordController;
  final isLoginPasswordVisible = false.obs;

  // Register controllers
  late TextEditingController registerEmailController;
  late TextEditingController registerPasswordController;
  late TextEditingController registerConfirmPasswordController;
  final isRegisterPasswordVisible = false.obs;
  final isRegisterConfirmPasswordVisible = false.obs;

  // Forgot password controller
  late TextEditingController forgotPasswordEmailController;

  @override
  void onInit() {
    super.onInit();
    // Initialize all controllers
    loginEmailController = TextEditingController();
    loginPasswordController = TextEditingController();
    registerEmailController = TextEditingController();
    registerPasswordController = TextEditingController();
    registerConfirmPasswordController = TextEditingController();
    forgotPasswordEmailController = TextEditingController();
  }

  // Toggle password visibility
  void toggleLoginPasswordVisibility() => isLoginPasswordVisible.toggle();
  void toggleRegisterPasswordVisibility() => isRegisterPasswordVisible.toggle();
  void toggleRegisterConfirmPasswordVisibility() => isRegisterConfirmPasswordVisible.toggle();

  // Login function
  void login() {
    if (loginFormKey.currentState!.validate()) {
      // Save credentials locally if needed before navigation
      final email = loginEmailController.text;
      final password = loginPasswordController.text;

      // Show success message
      Get.snackbar(
        'Success',
        'Login successful!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Clear controllers before navigation to prevent access after disposal
      loginEmailController.clear();
      loginPasswordController.clear();

      // Navigate to the home screen and clear the navigation stack
      Get.offAllNamed('/home');
    }
  }

  // Register function
  void register() {
    if (registerFormKey.currentState!.validate()) {
      // Save data locally if needed
      final email = registerEmailController.text;

      // Clear controllers before navigation
      registerEmailController.clear();
      registerPasswordController.clear();
      registerConfirmPasswordController.clear();

      // Simulating successful registration
      Get.snackbar(
        'Success',
        'Registration successful! Please login.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Navigate back to login after successful registration
      Get.offAllNamed('/login');
    }
  }

  // Reset password function
  void resetPassword() {
    if (forgotPasswordFormKey.currentState!.validate()) {
      // Save email locally if needed
      final email = forgotPasswordEmailController.text;

      // Clear controller before navigation
      forgotPasswordEmailController.clear();

      // Simulating password reset email sent
      Get.snackbar(
        'Success',
        'Password reset instructions sent to your email!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Navigate back to login after password reset
      Get.offAllNamed('/login');
    }
  }

  // Logout function
  void logout() {
    // Clear user data if necessary
    // ...

    // Navigate back to login screen
    Get.offAllNamed('/login');
  }

  @override
  void onClose() {
    // Dispose controllers
    loginEmailController.dispose();
    loginPasswordController.dispose();
    registerEmailController.dispose();
    registerPasswordController.dispose();
    registerConfirmPasswordController.dispose();
    forgotPasswordEmailController.dispose();
    super.onClose();
  }
}