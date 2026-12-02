import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find<AuthService>();

  // Observable untuk status login
  final RxBool isLoggedIn = false.obs;
  final RxString userEmail = ''.obs;
  
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Inisialisasi: dengerin perubahan status login
  Future<void> init() async {
    _auth.authStateChanges().listen((User? user) {
      if (user != null) {
        isLoggedIn.value = true;
        userEmail.value = user.email ?? '';
      } else {
        isLoggedIn.value = false;
        userEmail.value = '';
      }
    });
  }

  // Login dengan email & password
  Future<void> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      Get.snackbar('Sukses', 'Login berhasil', 
        backgroundColor: Colors.green, colorText: Colors.white);
      Get.offAllNamed('/home');
    } on FirebaseAuthException catch (e) {
      // Handle error spesifik dari Firebase
      String message = 'Login gagal';
      if (e.code == 'user-not-found') {
        message = 'Email tidak terdaftar';
      } else if (e.code == 'wrong-password') {
        message = 'Password salah';
      } else if (e.code == 'invalid-email') {
        message = 'Format email tidak valid';
      }
      Get.snackbar('Error', message, 
        backgroundColor: Colors.red, colorText: Colors.white);
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan tidak terduga',
        backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  // Register akun baru
  Future<void> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      Get.snackbar('Sukses', 'Akun berhasil dibuat',
        backgroundColor: Colors.green, colorText: Colors.white);
      Get.offAllNamed('/home');
    } on FirebaseAuthException catch (e) {
      String message = 'Registrasi gagal';
      if (e.code == 'weak-password') {
        message = 'Password terlalu lemah (min. 6 karakter)';
      } else if (e.code == 'email-already-in-use') {
        message = 'Email sudah terdaftar';
      } else if (e.code == 'invalid-email') {
        message = 'Format email tidak valid';
      }
      Get.snackbar('Error', message,
        backgroundColor: Colors.red, colorText: Colors.white);
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan tidak terduga',
        backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
    Get.offAllNamed('/login');
  }
}