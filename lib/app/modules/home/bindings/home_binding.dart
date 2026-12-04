import 'package:get/get.dart';
import '../../../core/network/dio_client.dart';
import '../../../data/local/meal_local_datasource.dart';
import '../../../data/remote/item_remote_datasource.dart';
import '../../../data/repository/item_repository.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MealLocalDatasource>(() => MealLocalDatasource());
    Get.lazyPut<ItemRemoteDataSource>(
        () => ItemRemoteDataSource(dio: DioClient.to.dio));
    Get.lazyPut<ItemRepository>(() => ItemRepository(
          remoteDataSource: Get.find(),
          localDatasource: Get.find(),
        ));
    Get.lazyPut<HomeController>(() => HomeController(repository: Get.find()));
  }
}