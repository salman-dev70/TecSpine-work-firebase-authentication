import 'package:firebase_auth_demo/viewmodels/signup_screen_controller.dart';
import 'package:firebase_auth_demo/views/common%20widgets/button.dart';
import 'package:firebase_auth_demo/views/common%20widgets/textfields.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final SignupController _loginController = Get.put(SignupController());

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
                'Welcome Back',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Get.theme.primaryColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Login Now',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 40),

              // Signup Form
              Obx(
                () => Form(
                  child: Column(
                    children: [
                      // Email Field
                      CustomTextField(
                        controller: _loginController.emailController,
                        labelText: 'Email Address',
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: const Icon(Icons.email_outlined),
                        errorText:
                            _loginController.emailError.value.isEmpty
                                ? null
                                : _loginController.emailError.value,
                        onChanged: (value) => _loginController.validateEmail(),
                      ),
                      const SizedBox(height: 20),

                      // Password Field
                      CustomTextField(
                        controller: _loginController.passwordController,
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        obscureText: !_loginController.isPasswordVisible.value,
                        prefixIcon: const Icon(Icons.lock_outline),
                        errorText:
                            _loginController.passwordError.value.isEmpty
                                ? null
                                : _loginController.passwordError.value,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _loginController.isPasswordVisible.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: _loginController.togglePasswordVisibility,
                        ),
                        onChanged:
                            (value) => _loginController.validatePassword(),
                      ),
                      const SizedBox(height: 30),

                      Obx(
                        () => SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed:
                                _loginController.isLoading.value
                                    ? null
                                    : _loginController.Login,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Get.theme.primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 2,
                            ),
                            child:
                                _loginController.isLoading.value
                                    ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                    : const Text(
                                      'Login Up',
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
                              onTap: _loginController.signInWithGoogle,
                              isLoading: _loginController.isLoading.value,
                            ),
                          ),
                          const SizedBox(width: 20),

                          // Facebook Button
                          SocialAuthButton(
                            icon: 'assets/images/facebook.png',
                            onTap: () {
                              Get.snackbar(
                                'Coming Soon',
                                'Facebook signup will be added soon',
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),

                      // Login Link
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
