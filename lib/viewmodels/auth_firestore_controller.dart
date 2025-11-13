import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_demo/services/firestore.dart';
import 'package:firebase_auth_demo/utils/Exception_handler.dart';
import 'package:firebase_auth_demo/views/home_screen.dart';
import 'package:firebase_auth_demo/views/login_screen.dart';
import 'package:get/get.dart';

import '../services/auth_services.dart';

import '../models/user_model.dart';

class AuthController extends GetxController {
  final AuthServices _authServices;
  final FirestoreService _firestoreService;

  AuthController({
    required AuthServices authServices,
    required FirestoreService firestoreService,
  }) : _authServices = authServices,
       _firestoreService = firestoreService;

  final currentUserId = ''.obs;
  final currentUserName = ''.obs;
  final currentUserEmail = ''.obs;
  final currentLoginType = ''.obs;

  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final isGoogleLoading = false.obs;

  @override
  void onReady() {
    _checkInitialAuthStatus();
  }

  void _checkInitialAuthStatus() {
    if (_authServices.isUserLoggedIn()) {
      String? userId = _authServices.getCurrentUserid();
      if (userId != null) {
        _getUserDataFromFirestore(userId);
      }
    }
  }

  Future<void> _getUserDataFromFirestore(String uid) async {
    try {
      UserModel user = await _firestoreService.getUser(uid);
      currentUserId.value = user.uid;
      currentUserName.value = user.userName;
      currentUserEmail.value = user.userEmail;
      currentLoginType.value = user.loginType;
      update();
    } catch (e) {
      errorMessage.value = ExceptionHandler.handleAuthException(e.toString());
    }
  }

  Future<void> signUpWithEmailAndPassword({
    required String userName,
    required String userEmail,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      update();

      User? user = await _authServices.createUser(
        email: userEmail,
        password: password,
      );

      if (user != null) {
        UserModel newUser = UserModel(
          uid: user.uid,
          userName: userName,
          userEmail: userEmail,
          loginType: 'email',
        );

        await _firestoreService.createUser(newUser);

        await _getUserDataFromFirestore(user.uid);

        isLoading.value = false;
        update();
        Get.offAll(() => HomeScreen());
        Get.snackbar('Success', 'Account created successfully!');
      }
    } catch (e) {
      isLoading.value = false;
      update();
      errorMessage.value = ExceptionHandler.handleAuthException(e.toString());
      Get.snackbar('Error', errorMessage.value);
    }
  }

  Future<void> signInWithEmailAndPassword({
    required String userEmail,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      update();
      print("Login button press");
      User? user = await _authServices.logInUSer(
        email: userEmail,
        password: password,
      );
      print("auth service user sy user mil gya");
      isLoading.value = false;
      update();
      if (user != null) {
        await _getUserDataFromFirestore(user.uid);
        print("firestore sy data mil gya");

        Get.offAll(() => HomeScreen());
        Get.snackbar('Success', 'Login successful!');
        print("Login hogya");
      }
    } catch (e) {
      errorMessage.value = ExceptionHandler.handleAuthException(e.toString());
      Get.snackbar('Error', errorMessage.value);
      isLoading.value = false;
      update();
    }
  }

  // Google sign in
  Future<void> signInWithGoogle() async {
    try {
      isGoogleLoading.value = true;
      errorMessage.value = '';
      update();
      // Google signin call
      User? user = await _authServices.signInWithGoogle();
      print("google sign in call");
      if (user != null) {
        // Check if user exists in Firestore
        bool exists = await _firestoreService.userExists(user.uid);

        if (!exists) {
          // Create new user in Firestore
          UserModel newUser = UserModel(
            uid: user.uid,
            userName: user.displayName ?? 'Google User',
            userEmail: user.email ?? '',
            loginType: 'google',
          );

          await _firestoreService.createUser(newUser);
          print("google sign in create");
        } else {}

        // Get user data from Firestore
        await _getUserDataFromFirestore(user.uid);
        update();
        isGoogleLoading.value = false;
        update();
        Get.offAll(() => HomeScreen());
        Get.snackbar('Success', 'Google login successful!');
      } else {
        isLoading.value = false;
      }
    } catch (e) {
      isGoogleLoading.value = false;
      errorMessage.value = ExceptionHandler.handleAuthException(e.toString());
      Get.snackbar('Error', errorMessage.value);
    }
  }

  // signIn with facebook
  Future<void> signInWithFacebook() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      User? user = await _authServices.signInWithFacebook();
      print("facebook sign in call");

      if (user != null) {
        bool exists = await _firestoreService.userExists(user.uid);

        if (!exists) {
          UserModel newUser = UserModel(
            uid: user.uid,
            userName: user.displayName ?? 'Facebook User',
            userEmail: user.email ?? '',
            loginType: 'facebook',
          );

          await _firestoreService.createUser(newUser);
          print("facebook user created in firestore");
        }

        await _getUserDataFromFirestore(user.uid);

        isLoading.value = false;
        Get.offAll(() => HomeScreen());
        Get.snackbar('Success', 'Facebook login successful!');
      } else {
        isLoading.value = false;
        Get.snackbar('Error', 'Facebook login cancelled');
      }
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = ExceptionHandler.handleAuthException(e.toString());
      Get.snackbar('Error', errorMessage.value);
    }
  }

  Future<void> updateUserProfile({
    required String userName,
    required String userEmail,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Firestore mein update karo
      await _firestoreService.updateName(
        uid: currentUserId.value,
        userName: userName,
      );

      currentUserName.value = userName;
      currentUserEmail.value = userEmail;

      isLoading.value = false;
      Get.snackbar('Success', 'Profile updated successfully!');
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = ExceptionHandler.handleAuthException(e.toString());
      Get.snackbar('Error', errorMessage.value);
    }
  }

  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await _authServices.signOut();

      currentUserId.value = '';
      currentUserName.value = '';
      currentUserEmail.value = '';
      currentLoginType.value = '';

      isLoading.value = false;
      update();
      Get.offAll(() => LoginScreen());
      Get.snackbar('Success', 'Logged out successfully!');
    } catch (e) {
      isLoading.value = false;
      update();
      errorMessage.value = ExceptionHandler.handleAuthException(e.toString());
      Get.snackbar('Error', errorMessage.value);
    }
  }

  void clearError() {
    errorMessage.value = '';
  }
}
