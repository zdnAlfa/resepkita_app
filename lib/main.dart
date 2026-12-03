import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/core/services/auth_service.dart';
import 'app/core/network/dio_client.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';
import 'app/core/services/firestore_service.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Daftarkan services global
  Get.put(AuthService());
  await AuthService.to.init();
  Get.put(DioClient()); // <-- TAMBAHKAN INI!
  Get.put(FirestoreService());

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
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
    );
  }
}