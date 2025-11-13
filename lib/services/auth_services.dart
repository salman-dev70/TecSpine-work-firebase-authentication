import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_demo/models/user_model.dart';
import 'package:firebase_auth_demo/services/firestore.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

import 'package:google_sign_in/google_sign_in.dart';

class AuthServices {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirestoreService _firestoreService = FirestoreService();

  // get current user
  User? get currentUser => firebaseAuth.currentUser;

  // create new User-----------
  Future<User?> createUser({
    required String email,
    required String password,
  }) async {
    UserCredential credential = await firebaseAuth
        .createUserWithEmailAndPassword(email: email, password: password);

    return credential.user;
  }

  // Login User-------
  Future<User?> logInUSer({
    required String email,
    required String password,
  }) async {
    UserCredential credential = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential.user;
  }

  // google sign in method

  Future<User?> signInWithGoogle() async {
    try {
      print(' GOOGLE SIGNIN: Starting.');

      // Step 1: Google Sign-In
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return null;
      }

      print('✅ GOOGLE: User selected ');

      // Step 2: Get authentication details
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Step 3: Create Firebase credential
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      print(' GOOGLE: Credentials created');

      // Step 4: Sign in to Firebase with Google credentials
      final UserCredential userCredential = await firebaseAuth
          .signInWithCredential(credential);

      print(' GOOGLE: Firebase signin successful ');
      return userCredential.user;
    } catch (e) {
      print(' GOOGLE SIGNIN Error: $e');
      rethrow;
    }
  }

  // Facebook login method
  Future<User?> signInWithFacebook() async {
    try {
      print(' FACEBOOK SIGNIN: Starting...');

      final LoginResult loginResult = await FacebookAuth.instance.login();

      if (loginResult.status == LoginStatus.success) {
        print(' FACEBOOK: Logged in successfully');

        // Facebook credential
        final OAuthCredential facebookAuthCredential =
            FacebookAuthProvider.credential(loginResult.accessToken!.token);

        // Firebase sign-in
        final UserCredential userCredential = await firebaseAuth
            .signInWithCredential(facebookAuthCredential);

        final user = userCredential.user;

        if (user != null) {
          print(' FACEBOOK: Firebase user created ');

          // Check if user already exists in Firestore
          bool exists = await _firestoreService.userExists(user.uid);

          // If not exists → create new Firestore document
          if (!exists) {
            final userModel = UserModel(
              uid: user.uid,
              userName: user.displayName ?? 'No Name',
              userEmail: user.email ?? '',
              loginType: 'facebook',
            );

            await _firestoreService.createUser(userModel);
            print(' FACEBOOK: New user added to Firestore');
          } else {
            print(' FACEBOOK: User already exists in Firestore');
          }
        }

        return user;
      } else if (loginResult.status == LoginStatus.cancelled) {
        print(' FACEBOOK: Login cancelled by user');
        return null;
      } else {
        print(' FACEBOOK: Login failed ');
        return null;
      }
    } catch (e) {
      print(' FACEBOOK SIGNIN Error: $e');
      rethrow;
    }
  }

  // signout method

  Future<void> signOut() async {
    await firebaseAuth.signOut();
  }

  // get current User
  String? getCurrentUserid() {
    return firebaseAuth.currentUser?.uid;
  }

  // check user Loged in
  bool isUserLoggedIn() {
    return firebaseAuth.currentUser != null;
  }

  // get user email
  String? getUserEmail() {
    return firebaseAuth.currentUser?.email;
  }

  //get user display name
  String? getUserDisplayName() {
    return firebaseAuth.currentUser?.displayName;
  }
}
