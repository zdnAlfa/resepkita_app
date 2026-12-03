import '../models/item_model.dart';
import '../remote/item_remote_datasource.dart';

// TUJUAN: Jembatan antara Controller dan DataSource
// UNTUK APA: Controller nggak perlu tahu data dari API atau Cache
// DARI MANA: Pattern Repository (Clean Architecture)
// MASALAH POTENSIAL: Langsung panggil API di Controller = susah test & maintain

class ItemRepository {
  final ItemRemoteDataSource remoteDataSource;

  ItemRepository({required this.remoteDataSource});

  Future<List<MealModel>> fetchAllMeals() async {
    return await remoteDataSource.fetchAllMeals();
  }

  Future<List<MealModel>> searchMeals(String query) async {
    return await remoteDataSource.searchMeals(query);
  }

  Future<MealModel?> fetchMealDetail(String id) async {
    return await remoteDataSource.fetchMealDetail(id);
  }

  Future<List<String>> fetchCategories() async {
    return await remoteDataSource.fetchCategories();
  }
}