import '../local/meal_local_datasource.dart';
import '../models/item_model.dart';
import '../remote/item_remote_datasource.dart';

// APA: network-first dengan fallback cache.
// KENAPA: online = data segar + cache diperbarui; offline = cache terakhir, bukan layar kosong.
// DARI MANA: pola repository yang sama, kini punya dua sumber (remote + local).
class ItemRepository {
  ItemRepository({
    required this.remoteDataSource,
    required this.localDatasource,
  });

  final ItemRemoteDataSource remoteDataSource;
  final MealLocalDatasource localDatasource;

  Future<({List<MealModel> meals, bool fromCache})> fetchAllMeals() async {
    try {
      final meals = await remoteDataSource.fetchAllMeals();
      await localDatasource.saveAll(meals);
      return (meals: meals, fromCache: false);
    } catch (_) {
      final cached = localDatasource.readAll();
      if (cached.isNotEmpty) return (meals: cached, fromCache: true);
      rethrow; // belum pernah online sama sekali -> biar state error yang bicara
    }
  }

  Future<List<MealModel>> searchMeals(String query) =>
      remoteDataSource.searchMeals(query);

  Future<MealModel?> fetchMealDetail(String id) =>
      remoteDataSource.fetchMealDetail(id);

  Future<List<String>> fetchCategories() => remoteDataSource.fetchCategories();
}
