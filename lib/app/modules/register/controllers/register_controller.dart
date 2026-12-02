import 'package:get/get.dart';

class RegisterController extends GetxController {
  final email = ''.obs;
  final password = ''.obs;
  final confirmPassword = ''.obs;
  final isLoading = false.obs;

  Future<void> register() async {
    // Stub - nanti validasi password match & Firebase Auth
  }
}