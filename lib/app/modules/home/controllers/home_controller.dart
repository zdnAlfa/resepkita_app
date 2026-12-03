import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../data/models/item_model.dart';
import '../../../data/repository/item_repository.dart';

class HomeController extends GetxController {
  final ItemRepository repository;

  HomeController({required this.repository});

  final meals = <MealModel>[].obs;
  final allMeals = <MealModel>[].obs; // Simpan semua data untuk filter lokal
  final categories = <String>[].obs;
  final isLoading = false.obs;
  final searchQuery = ''.obs;
  final selectedCategory = 'Semua'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchMeals();
  }

  Future<void> fetchMeals() async {
    isLoading.value = true;
    try {
      final result = await repository.fetchAllMeals();
      allMeals.value = result;
      meals.value = result;
    } catch (e) {
      Get.snackbar('Error', 'Gagal memuat resep: $e',
        backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCategories() async {
    try {
      final result = await repository.fetchCategories();
      categories.value = ['Semua', ...result];
    } catch (e) {
      // Fallback categories kalau API gagal
      categories.value = ['Semua', 'Beef', 'Chicken', 'Seafood', 'Vegetarian'];
    }
  }

  void search(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
    _applyFilters();
  }

  void _applyFilters() {
    List<MealModel> filtered = allMeals;

    // Filter kategori
    if (selectedCategory.value != 'Semua') {
      filtered = filtered.where((meal) => meal.category == selectedCategory.value).toList();
    }

    // Filter search
    if (searchQuery.value.isNotEmpty) {
      filtered = filtered.where((meal) =>
        meal.title.toLowerCase().contains(searchQuery.value.toLowerCase())
      ).toList();
    }

    meals.value = filtered;
  }
}