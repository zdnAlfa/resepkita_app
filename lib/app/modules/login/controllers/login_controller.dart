import 'package:get/get.dart';

// TUJUAN: Otak dari halaman login. Mengelola state email, password, loading.
// UNTUK APA: Memisahkan logika validasi & Firebase Auth dari UI.
// DARI MANA: Prinsip MVVM - ViewModel layer.
// MASALAH POTENSIAL: Menyimpan password di plain text Rx = celah keamanan.
class LoginController extends GetxController {
  final email = ''.obs;
  final password = ''.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Nanti kita isi logic cek user sudah login atau belum
  }

  Future<void> login() async {
    // Stub - nanti diisi Firebase Auth logic
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));
    isLoading.value = false;
  }

  @override
  void onClose() {
    super.onClose();
  }
}