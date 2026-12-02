import 'package:flutter/material.dart'; // WAJIB: RouteSettings hidup di sini
import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../../routes/app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  // PRIORITAS: Semakin tinggi angka, semakin dulu dicek.
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    // Cek apakah user sudah login lewat AuthService
    if (AuthService.to.isLoggedIn.value) {
      return null; // Izinkan lanjut ke halaman yang dituju
    } else {
      // Jika belum login, lempar ke halaman Login
      return const RouteSettings(name: Routes.LOGIN);
    }
  }
}