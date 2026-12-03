import 'package:dio/dio.dart';
import '../models/item_model.dart';

// APA: lapisan yang menembak API TheMealDB.
// KENAPA: search.php?f= mengembalikan objek penuh: kategori, area, instruksi.
//         filter.php hanya 3 field -> kategori hilang -> filter chip tidak pernah cocok.
// DARI MANA: endpoint publik TheMealDB v1.
class ItemRemoteDataSource {
  final Dio dio;
  ItemRemoteDataSource({required this.dio});

  Future<List<MealModel>> fetchAllMeals() async {
    final letters = 'abcdefghijklmnopqrstuvwxyz'.split('');
    final mealsById = <String, MealModel>{};

    // Ambil resep per huruf; batch kecil menghindari 26 request serentak.
    for (var start = 0; start < letters.length; start += 5) {
      final batch = letters.skip(start).take(5);
      final responses = await Future.wait(
        batch.map(
          (letter) => dio.get('/search.php', queryParameters: {'f': letter}),
        ),
      );

      for (final response in responses) {
        final List? mealsJson = response.data['meals'] as List?;
        if (mealsJson == null) continue;

        for (final json in mealsJson) {
          final meal = MealModel.fromJson(json as Map<String, dynamic>);
          mealsById.putIfAbsent(meal.id, () => meal);
        }
      }
    }

    // ID resep menjadi kunci agar hasil tetap unik sebelum ditampilkan.
    return mealsById.values.toList();
  }

  Future<List<MealModel>> searchMeals(String query) async {
    final response = await dio.get(
      '/search.php',
      queryParameters: {'s': query},
    );
    final List? mealsJson = response.data['meals'] as List?;
    if (mealsJson == null) return [];
    return mealsJson
        .map((json) => MealModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<MealModel?> fetchMealDetail(String id) async {
    final response = await dio.get('/lookup.php', queryParameters: {'i': id});
    final List? mealsJson = response.data['meals'] as List?;
    if (mealsJson == null || mealsJson.isEmpty) return null;
    return MealModel.fromJson(mealsJson.first as Map<String, dynamic>);
  }

  Future<List<String>> fetchCategories() async {
    final response = await dio.get('/categories.php');
    final List? cats = response.data['categories'] as List?;
    if (cats == null) return [];
    return cats
        .map((json) => (json['strCategory'] ?? '').toString())
        .where((name) => name.isNotEmpty)
        .toList();
  }
}
