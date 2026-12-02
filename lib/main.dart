import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/core/services/auth_service.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Daftarkan AuthService sebagai dependency global
  Get.put(AuthService());
  await AuthService.to.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ResepKita',
      debugShowCheckedModeBanner: false,
      initialRoute: '/home', // Atau '/login' jika ingin strict
      getPages: AppPages.pages,
      theme: ThemeData.light(), // Nanti bisa ditambah Bonus Dark Mode
    );
  }
}