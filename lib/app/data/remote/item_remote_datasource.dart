import 'package:dio/dio.dart';
import '../models/item_model.dart';

// TUJUAN: Tempat "menembak" API TheMealDB
// UNTUK APA: Mengambil data mentah dari internet
// DARI MANA: TheMealDB Public API
// MASALAH POTENSIAL: API down atau internet mati = exception

class ItemRemoteDataSource {
  final Dio dio;

  ItemRemoteDataSource({required this.dio});

  // Ambil semua resep (sebenarnya TheMealDB nggak ada endpoint "semua", jadi kita fetch by category)
  Future<List<MealModel>> fetchAllMeals() async {
    try {
      // TheMealDB tidak punya endpoint "/all meals", jadi kita fetch by category "Beef" sebagai contoh awal
      final response = await dio.get('/filter.php?c=Beef');
      
      // CRITICAL: Cek apakah response.data['meals'] null atau bukan
      final List? mealsJson = response.data['meals'] as List?;
      
      if (mealsJson == null) {
        return []; // Return empty list, bukan null!
      }

      return mealsJson.map((json) => MealModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception('Gagal mengambil data: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan tidak terduga: $e');
    }
  }

  // Cari resep berdasarkan nama
  Future<List<MealModel>> searchMeals(String query) async {
    try {
      final response = await dio.get('/search.php', queryParameters: {'s': query});
      
      final List? mealsJson = response.data['meals'] as List?;
      
      if (mealsJson == null) {
        return []; // TheMealDB return null kalau nggak ketemu!
      }

      return mealsJson.map((json) => MealModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception('Gagal mencari resep: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan tidak terduga: $e');
    }
  }

  // Ambil detail resep by ID
  Future<MealModel?> fetchMealDetail(String id) async {
    try {
      final response = await dio.get('/lookup.php', queryParameters: {'i': id});
      
      final List? mealsJson = response.data['meals'] as List?;
      
      if (mealsJson == null || mealsJson.isEmpty) {
        return null;
      }

      return MealModel.fromJson(mealsJson.first);
    } on DioException catch (e) {
      throw Exception('Gagal mengambil detail: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan tidak terduga: $e');
    }
  }

  // Ambil daftar kategori (untuk Bonus A: Filter Kategori)
  Future<List<String>> fetchCategories() async {
    try {
      final response = await dio.get('/categories.php');
      
      final List? categoriesJson = response.data['categories'] as List?;
      
      if (categoriesJson == null) {
        return [];
      }

      return categoriesJson.map((json) => json['strCategory'] as String).toList();
    } on DioException catch (e) {
      throw Exception('Gagal mengambil kategori: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan tidak terduga: $e');
    }
  }
}