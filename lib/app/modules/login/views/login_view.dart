import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/login_controller.dart';

// TUJUAN: Wajah halaman login.
// UNTUK APA: Menampilkan form email & password.
// DARI MANA: Flutter Material UI.
// MASALAH POTENSIAL: Menaruh logika bisnis di sini = pelanggaran MVVM.
class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Halaman Login - Stub', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            Obx(() => controller.isLoading.value
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: controller.login,
                    child: const Text('Login'),
                  )),
          ],
        ),
      ),
    );
  }
}