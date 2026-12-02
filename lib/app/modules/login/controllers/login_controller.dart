import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/auth_service.dart';

class LoginController extends GetxController {
  // TextEditingController untuk input form
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  
  // Form key untuk validasi
  final formKey = GlobalKey<FormState>();
  
  // State loading
  final isLoading = false.obs;

  @override
  void onClose() {
    // Hapus controller biar nggak memory leak
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // Validasi & login
  Future<void> login() async {
    // Cek validasi form dulu
    if (!formKey.currentState!.validate()) {
      return;
    }

    isLoading.value = true;
    
    try {
      await AuthService.to.login(
        emailController.text.trim(),
        passwordController.text,
      );
    } finally {
      isLoading.value = false;
    }
  }
}