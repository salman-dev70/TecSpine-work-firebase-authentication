import 'package:firebase_auth_demo/viewmodels/auth_firestore_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();

  final isEditing = false.obs;
  final isLoading = false.obs;

  String get userName => _authController.currentUserName.value;
  String get userEmail => _authController.currentUserEmail.value;
  String get loginType => _authController.currentLoginType.value;
  String get userId => _authController.currentUserId.value;

  @override
  void onInit() {
    ever(_authController.currentUserName, (name) {
      if (!isEditing.value) {
        nameController.text = name;
      }
      update();
    });

    ever(_authController.currentUserEmail, (email) {
      if (!isEditing.value) {
        emailController.text = email;
      }
      update();
    });

    // Load initial data
    nameController.text = _authController.currentUserName.value;
    emailController.text = _authController.currentUserEmail.value;

    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    super.onClose();
  }

  // Toggle edit mode
  void toggleEdit() {
    isEditing.value = !isEditing.value;
    if (!isEditing.value) {
      // Reset to original values if cancel edit
      nameController.text = userName;
      emailController.text = userEmail;
    }
    update();
  }

  // Update profile
  Future<void> updateProfile() async {
    try {
      isLoading.value = true;
      update();

      await _authController.updateUserProfile(
        userName: nameController.text.trim(),
        userEmail: emailController.text.trim(),
      );

      isEditing.value = false;
      Get.snackbar('Success', 'Profile updated successfully!');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
      update();
    }
  }

  // Sign out
  Future<void> signOut() async {
    isLoading.value = true;
    update();
    await _authController.signOut();
  }
}
