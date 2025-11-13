import 'package:firebase_auth_demo/viewmodels/home_screen_controller.dart';
import 'package:firebase_auth_demo/views/common%20widgets/textfields.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final HomeController _homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          Obx(
            () => IconButton(
              icon: Icon(
                _homeController.isEditing.value ? Icons.close : Icons.edit,
              ),
              onPressed: _homeController.toggleEdit,
              tooltip:
                  _homeController.isEditing.value ? 'Cancel' : 'Edit Profile',
            ),
          ),
          // Sign Out Button
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _homeController.signOut,
            tooltip: 'Sign Out',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _buildProfileHeader(),
              const SizedBox(height: 30),

              _buildUserDetailsCard(),
              const SizedBox(height: 20),

              // Update Button
              Obx(
                () =>
                    _homeController.isEditing.value
                        ? _buildUpdateButton()
                        : const SizedBox(),
              ),

              Obx(
                () =>
                    _homeController.isLoading.value
                        ? CircularProgressIndicator()
                        : ElevatedButton(
                          onPressed: _homeController.signOut,
                          child: Text("Log Out"),
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return GetBuilder<HomeController>(
      builder: (controller) {
        return Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue[100],
              child: const Icon(Icons.person, size: 50, color: Colors.blue),
            ),
            const SizedBox(height: 16),
            Text(
              controller.userName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              controller.userEmail,
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        );
      },
    );
  }

  Widget _buildUserDetailsCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Login Type
            _buildDetailItem(
              icon: Icons.login,
              label: 'Login Type',
              value: _homeController.loginType.toUpperCase(),
            ),
            const SizedBox(height: 20),

            // Editable Fields
            Obx(
              () =>
                  _homeController.isEditing.value
                      ? _buildEditableFields()
                      : _buildReadOnlyFields(),
            ),
          ],
        ),
      ),
    );
  }

  // Detail Item Widget
  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Read Only Fields
  Widget _buildReadOnlyFields() {
    return Column(
      children: [
        _buildDetailItem(
          icon: Icons.person,
          label: 'Full Name',
          value: _homeController.userName,
        ),
        const SizedBox(height: 16),
        _buildDetailItem(
          icon: Icons.email,
          label: 'Email Address',
          value: _homeController.userEmail,
        ),
      ],
    );
  }

  // Editable Fields
  Widget _buildEditableFields() {
    return Column(
      children: [
        CustomTextField(
          controller: _homeController.nameController,
          labelText: 'Full Name',
          hintText: 'Enter your name',
          prefixIcon: const Icon(Icons.person),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  // Update Button
  Widget _buildUpdateButton() {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed:
              _homeController.isLoading.value
                  ? null
                  : _homeController.updateProfile,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child:
              _homeController.isLoading.value
                  ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                  : const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.save, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'Save Changes',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
        ),
      ),
    );
  }
}
