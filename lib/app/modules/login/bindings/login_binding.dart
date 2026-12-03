import 'package:get/get.dart';
import '../controllers/login_controller.dart';

// TUJUAN: Menyuntikkan LoginController ke memori saat halaman Login dibuka.
// UNTUK APA: Memastikan View bisa akses controller tanpa manual Get.put().
// DARI MANA: Pola Dependency Injection GetX.
// MASALAH POTENSIAL: Lupa daftar binding di app_pages.dart = "Controller not found" error.
class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }
}