import 'package:hive_ce/hive.dart';

part 'meal_cache.g.dart';

// APA: entity khusus penyimpanan lokal, terpisah dari MealModel (JSON API).
// KENAPA: HiveObject + field mutable = bentuk paling didukung generator;
//         MealModel tetap murni untuk parsing, tidak dicemari anotasi Hive.
// DARI MANA: hive_ce + hive_ce_generator -> TypeAdapter di meal_cache.g.dart.
@GenerateAdapters([AdapterSpec<MealCache>()])
class MealCache extends HiveObject {
  MealCache({
    required this.id,
    required this.title,
    required this.category,
    required this.area,
    required this.imageUrl,
    required this.instructions,
  });

  String id;
  String title;
  String category;
  String area;
  String imageUrl;
  String instructions;
}
