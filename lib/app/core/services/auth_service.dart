import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find<AuthService>();

  // Observable boolean untuk status login. UI akan listen perubahan ini.
  final RxBool isLoggedIn = false.obs;
  
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> init() async {
    // Cek status login saat aplikasi pertama kali dibuka
    _auth.authStateChanges().listen((User? user) {
      isLoggedIn.value = user != null;
    });
  }

  Future<void> logout() async {
    await _auth.signOut();
    // Setelah logout, paksa kembali ke login
    Get.offAllNamed('/login');
  }
}