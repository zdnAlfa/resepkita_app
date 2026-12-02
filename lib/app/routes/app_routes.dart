// TUJUAN: Menyimpan konstanta nama rute agar tidak terjadi typo saat navigasi.
// UNTUK APA: Memudahkan pemanggilan Get.toNamed(Routes.HOME) tanpa mengetik string manual.
// DARI MANA: Best practice GetX untuk maintainability kode.
abstract class Routes {
  static const LOGIN = '/login';
  static const REGISTER = '/register';
  static const HOME = '/home';
  static const DETAIL = '/detail';
  static const SAVED = '/saved';
}