import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/item_model.dart';
import '../../../data/repository/item_repository.dart';

// APA: otak Home: state loading/error/empty/success + filter lokal reaktif.
// KENAPA filter lokal: satu fetch di awal, chip & search menyaring di memori ->
//         instan, tanpa spam request ke API publik (rate-limit aman).
// DARI MANA: pola GetX Controller + Repository.
class HomeController extends GetxController {
  HomeController({required this.repository});
  final ItemRepository repository;

  final meals = <MealModel>[].obs;
  final allMeals = <MealModel>[].obs;
  final categoryValues = <String>[].obs; // nilai asli API: Beef, Chicken, ...
  final isLoading = false.obs;
  final isError = false.obs;
  final errorMessage = ''.obs;
  final searchQuery = ''.obs;
  final selectedCategory = ''.obs; // '' berarti Semua

  final searchController = TextEditingController();

  // Label chip mengikuti wireframe (Bahasa Indonesia), nilai filter tetap nilai API.
  static const _labelId = {
    'Beef': 'Sapi',
    'Chicken': 'Ayam',
    'Seafood': 'Seafood',
    'Vegetarian': 'Sayur',
    'Vegan': 'Vegan',
    'Dessert': 'Dessert',
    'Lamb': 'Kambing',
    'Goat': 'Kambing',
    'Pasta': 'Pasta',
    'Breakfast': 'Sarapan',
    'Starter': 'Pembuka',
    'Side': 'Pendamping',
    'Pork': 'Babi',
    'Miscellaneous': 'Lainnya',
  };

  String labelFor(String value) =>
      value.isEmpty ? 'Semua' : (_labelId[value] ?? value);

  bool get hasActiveFilter =>
      searchQuery.value.isNotEmpty || selectedCategory.value.isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    loadAll();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> loadAll() async {
    isLoading.value = true;
    isError.value = false;
    try {
      final result = await repository.fetchAllMeals();
      allMeals.value = result.meals;

      if (result.fromCache) {
        categoryValues.value = _categoriesFromMeals();
        Get.snackbar(
          'Mode Offline',
          'Menampilkan resep yang tersimpan di perangkat.',
        );
      } else {
        try {
          categoryValues.value = await repository.fetchCategories();
        } catch (_) {
          // Kategori gagal bukan fatal: daftar resep tetap bisa tampil & difilter.
          categoryValues.value = _categoriesFromMeals();
        }
      }

      _applyFilters();
    } catch (e) {
      debugPrint('Home loadAll gagal: $e'); // teknis ke log, bukan ke user
      isError.value = true;
      errorMessage.value = 'Gagal memuat resep. Periksa koneksi internetmu.';
    } finally {
      isLoading.value = false;
    }
  }

  List<String> _categoriesFromMeals() {
    final categories =
        allMeals
            .map((meal) => meal.category)
            .where((category) => category.isNotEmpty)
            .toSet()
            .toList()
          ..sort();
    return categories;
  }

  void search(String query) {
    searchQuery.value = query.trim();
    _applyFilters();
  }

  void selectCategory(String value) {
    selectedCategory.value = value;
    _applyFilters();
  }

  void resetFilters() {
    searchController.clear();
    searchQuery.value = '';
    selectedCategory.value = '';
    _applyFilters();
  }

  void _applyFilters() {
    var filtered = allMeals.toList();
    final cat = selectedCategory.value.toLowerCase();
    if (cat.isNotEmpty) {
      filtered = filtered
          .where((m) => m.category.toLowerCase() == cat)
          .toList();
    }
    final q = searchQuery.value.toLowerCase();
    if (q.isNotEmpty) {
      filtered = filtered
          .where((m) => m.title.toLowerCase().contains(q))
          .toList();
    }
    meals.value = filtered;
  }
}
