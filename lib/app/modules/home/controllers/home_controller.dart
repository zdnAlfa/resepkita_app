import 'package:get/get.dart';

class HomeController extends GetxController {
  final items = [].obs;
  final isLoading = false.obs;
  final searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchItems();
  }

  Future<void> fetchItems() async {
    // Stub - nanti pakai DioClient ke TheMealDB
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));
    isLoading.value = false;
  }

  void search(String query) {
    searchQuery.value = query;
    // Nanti filter items berdasarkan query
  }
}