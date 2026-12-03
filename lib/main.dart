import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/core/network/dio_client.dart';
import 'app/core/services/auth_service.dart';
import 'app/core/services/firestore_service.dart';
import 'app/core/services/theme_service.dart';
import 'app/core/theme/app_theme.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  Get.put(AuthService());
  await AuthService.to.init();
  Get.put(DioClient());
  Get.put(FirestoreService());
  await Get.putAsync(() => ThemeService().init()); // tunggu prefs terbaca dulu

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ResepKita',
      debugShowCheckedModeBanner: false,
      initialRoute: '/home',
      getPages: AppPages.pages,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeService.to.isDark.value ? ThemeMode.dark : ThemeMode.light,
    );
  }
}