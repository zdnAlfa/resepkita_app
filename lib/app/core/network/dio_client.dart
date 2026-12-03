import 'package:dio/dio.dart';
import 'package:get/get.dart';

// TUJUAN: Wrapper HTTP client untuk request API
// UNTUK APA: Centralized base URL, timeout, dan error handling
// DARI MANA: Dio package (pub.dev)
// MASALAH POTENSIAL: Base URL salah = semua request gagal

class DioClient extends GetxService {
  static DioClient get to => Get.find<DioClient>();
  
  late final Dio _dio;

  @override
  void onInit() {
    super.onInit();
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://www.themealdb.com/api/json/v1/1',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Interceptor untuk logging & error handling
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) {
          // Log error untuk debugging
          print('DIO ERROR: ${error.message}');
          handler.next(error);
        },
      ),
    );
  }

  Dio get dio => _dio;
}