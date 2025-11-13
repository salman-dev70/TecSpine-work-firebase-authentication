import 'package:firebase_auth_demo/viewmodels/signup_screen_controller.dart';
import 'package:firebase_auth_demo/views/common%20widgets/button.dart';
import 'package:firebase_auth_demo/views/common%20widgets/textfields.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({Key? key}) : super(key: key);

  final SignupController _signupController = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Button
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back_ios, size: 24),
              ),
              const SizedBox(height: 20),

              // Title
              Text(
                'Create Account',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Get.theme.primaryColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign up to get started',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 40),

              // Signup Form
              Obx(
                () => Form(
                  child: Column(
                    children: [
                      // Name Field
                      Container(
                        child: CustomTextField(
                          controller: _signupController.nameController,
                          labelText: 'Full Name',
                          hintText: 'Enter your full name',
                          keyboardType: TextInputType.name,
                          prefixIcon: const Icon(Icons.person_outline),
                          errorText:
                              _signupController.nameError.value.isEmpty
                                  ? null
                                  : _signupController.nameError.value,
                          onChanged:
                              (value) => _signupController.validateName(),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Email Field
                      Container(
                        child: CustomTextField(
                          controller: _signupController.emailController,
                          labelText: 'Email Address',
                          hintText: 'Enter your email',
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: const Icon(Icons.email_outlined),
                          errorText:
                              _signupController.emailError.value.isEmpty
                                  ? null
                                  : _signupController.emailError.value,
                          onChanged:
                              (value) => _signupController.validateEmail(),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Password Field
                      CustomTextField(
                        controller: _signupController.passwordController,
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        obscureText: !_signupController.isPasswordVisible.value,
                        prefixIcon: const Icon(Icons.lock_outline),
                        errorText:
                            _signupController.passwordError.value.isEmpty
                                ? null
                                : _signupController.passwordError.value,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _signupController.isPasswordVisible.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: _signupController.togglePasswordVisibility,
                        ),
                        onChanged:
                            (value) => _signupController.validatePassword(),
                      ),
                      const SizedBox(height: 30),

                      Obx(
                        () => SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed:
                                _signupController.isLoading.value
                                    ? null
                                    : _signupController.signup,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Get.theme.primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 2,
                            ),
                            child:
                                _signupController.isLoading.value
                                    ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                    : const Text(
                                      'Sign Up',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Divider
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey[300])),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'Or sign up with',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ),
                          Expanded(child: Divider(color: Colors.grey[300])),
                        ],
                      ),
                      const SizedBox(height: 30),

                      // Social Signup Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Google Button
                          Obx(
                            () => SocialAuthButton(
                              icon: 'assets/images/google.png',
                              onTap: _signupController.signInWithGoogle,
                              isLoading: _signupController.isLoading.value,
                            ),
                          ),
                          const SizedBox(width: 20),

                          // Facebook Button
                          SocialAuthButton(
                            icon: 'assets/images/facebook.png',
                            onTap: () {
                              _signupController.signInWithFacebook();
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),

                      // Login Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account? ',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 16,
                            ),
                          ),
                          GestureDetector(
                            onTap: _signupController.navigateToLogin,
                            child: Text(
                              'Sign In',
                              style: TextStyle(
                                color: Get.theme.primaryColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
