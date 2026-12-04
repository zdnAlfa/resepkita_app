import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:resepkita_app/app/data/local/meal_local_datasource.dart';
import 'package:resepkita_app/app/data/models/hive_registrar.g.dart';
import 'package:resepkita_app/app/data/models/item_model.dart';
import 'package:resepkita_app/app/data/models/meal_cache.dart';

void main() {
  late Directory tempDirectory;
  late MealLocalDatasource datasource;

  setUp(() async {
    tempDirectory = await Directory.systemTemp.createTemp('meal_cache_test_');
    Hive.init(tempDirectory.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapters();
    }
    await Hive.openBox<MealCache>(MealLocalDatasource.boxName);
    datasource = MealLocalDatasource();
  });

  tearDown(() async {
    await Hive.close();
    await tempDirectory.delete(recursive: true);
  });

  test('saves meals and reads them back from the local cache', () async {
    final meal = MealModel(
      id: '52772',
      title: 'Teriyaki Chicken Casserole',
      category: 'Chicken',
      area: 'Japanese',
      imageUrl: 'https://example.com/meal.jpg',
      instructions: 'Bake until cooked.',
    );

    await datasource.saveAll([meal]);

    final cachedMeals = datasource.readAll();
    expect(datasource.hasCache, isTrue);
    expect(cachedMeals, hasLength(1));
    expect(cachedMeals.single.id, meal.id);
    expect(cachedMeals.single.title, meal.title);
    expect(cachedMeals.single.instructions, meal.instructions);
  });
}
