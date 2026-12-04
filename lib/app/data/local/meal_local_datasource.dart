import 'package:hive_ce/hive.dart';
import '../models/item_model.dart';
import '../models/meal_cache.dart';

// APA: pembaca/penulis cache katalog di box Hive.
// KENAPA: addAll memakai key integer berurutan -> urutan tampil stabil saat offline.
// DARI MANA: box yang dibuka sekali di main sebelum runApp.
class MealLocalDatasource {
  static const boxName = 'meal_cache';

  Box<MealCache> get _box => Hive.box<MealCache>(boxName);

  bool get hasCache => _box.isNotEmpty;

  Future<void> saveAll(List<MealModel> meals) async {
    await _box.clear();
    await _box.addAll(
      meals.map(
        (m) => MealCache(
          id: m.id,
          title: m.title,
          category: m.category,
          area: m.area,
          imageUrl: m.imageUrl,
          instructions: m.instructions,
        ),
      ),
    );
  }

  List<MealModel> readAll() => _box.values
      .map(
        (c) => MealModel(
          id: c.id,
          title: c.title,
          category: c.category,
          area: c.area,
          imageUrl: c.imageUrl,
          instructions: c.instructions,
        ),
      )
      .toList();
}
