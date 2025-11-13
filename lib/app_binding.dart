import 'package:firebase_auth_demo/services/auth_services.dart';
import 'package:firebase_auth_demo/services/firestore.dart';
import 'package:firebase_auth_demo/viewmodels/auth_firestore_controller.dart';
import 'package:firebase_auth_demo/viewmodels/home_screen_controller.dart';
import 'package:get/get.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthServices>(() => AuthServices(), fenix: true);
    Get.lazyPut<FirestoreService>(() => FirestoreService(), fenix: true);

    Get.lazyPut<AuthController>(
      () => AuthController(
        authServices: Get.find<AuthServices>(),
        firestoreService: Get.find<FirestoreService>(),
      ),
      fenix: true,
    );
    Get.lazyPut(() => HomeController(), fenix: true);
  }
}
