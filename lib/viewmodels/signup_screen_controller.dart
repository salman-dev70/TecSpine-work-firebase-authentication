import 'package:firebase_auth_demo/utils/Exception_handler.dart';
import 'package:firebase_auth_demo/viewmodels/auth_firestore_controller.dart';
import 'package:firebase_auth_demo/views/home_screen.dart';
import 'package:firebase_auth_demo/views/login_screen.dart';

import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SignupController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final isPasswordVisible = false.obs;
  final nameError = ''.obs;
  final emailError = ''.obs;
  final passwordError = ''.obs;

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  // Form validation
  void validateName() {
    if (nameController.text.isEmpty) {
      nameError.value = 'Please enter your full name';
    } else if (nameController.text.length < 3) {
      nameError.value = 'Name should be at least 3 characters';
    } else {
      nameError.value = ''; // Clear error
    }
  }

  void validateEmail() {
    if (emailController.text.isEmpty) {
      emailError.value = 'Please enter your email';
    } else if (!GetUtils.isEmail(emailController.text)) {
      emailError.value = 'Please enter a valid email';
    } else {
      emailError.value = ''; // Clear error
    }
  }

  void validatePassword() {
    if (passwordController.text.isEmpty) {
      passwordError.value = 'Please enter your password';
    } else if (passwordController.text.length < 6) {
      passwordError.value = 'Password should be at least 6 characters';
    } else {
      passwordError.value = ''; // Clear error
    }
  }

  bool get isFormValid {
    return nameError.value.isEmpty &&
        emailError.value.isEmpty &&
        passwordError.value.isEmpty &&
        nameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        passwordController.text.isNotEmpty;
  }

  // Signup method

  Future<void> signup() async {
    try {
      validateName();
      validateEmail();
      validatePassword();
      isLoading.value = true;
      update();
      if (!isFormValid) {
        Get.snackbar('Error', 'Please fix the errors above');
        return;
      }

      final authController = Get.find<AuthController>();

      await authController.signUpWithEmailAndPassword(
        userName: nameController.text.trim(),
        userEmail: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
    } catch (e) {
      isLoading.value = false;
      update();
      Get.snackbar('Error', ExceptionHandler.handleAuthException(e.toString()));
    }
  }

  // Login method
  Future<void> Login() async {
    try {
      validateEmail();
      validatePassword();
      isLoading.value = true;
      update();
      if (!isFormValid) {
        Get.snackbar("Login Failed", "Please Enter your Email and Password");

        final authController = Get.find<AuthController>();
        await authController.signInWithEmailAndPassword(
          userEmail: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
      }
      isLoading.value = false;
      update();
    } catch (e) {
      isLoading.value = false;
      update();
      Get.snackbar("Error", ExceptionHandler.handleAuthException(e.toString()));
    }
  }

  // sign in with google
  Future<void> signInWithGoogle() async {
    isLoading.value = true;
    update();
    final authController = Get.find<AuthController>();

    await authController.signInWithGoogle();
    isLoading.value = false;
    update();
  }

  void signInWithFacebook() {
    final authController = Get.find<AuthController>();
    authController.signInWithFacebook();
  }

  void clearFields() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    nameError.value = '';
    emailError.value = '';
    passwordError.value = '';
  }

  void navigateToLogin() {
    Get.to(() => LoginScreen());
  }
}
