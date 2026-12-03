import 'package:get/get.dart';
import '../../../core/network/dio_client.dart';
import '../../../data/remote/item_remote_datasource.dart';
import '../../../data/repository/item_repository.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Inject DioClient kalau belum ada
    if (!Get.isRegistered<DioClient>()) {
      Get.put(DioClient());
    }

    // Inject Repository dengan dependency
    Get.lazyPut<ItemRemoteDataSource>(
      () => ItemRemoteDataSource(dio: DioClient.to.dio),
    );
    
    Get.lazyPut<ItemRepository>(
      () => ItemRepository(remoteDataSource: Get.find<ItemRemoteDataSource>()),
    );

    // Inject Controller dengan repository
    Get.lazyPut<HomeController>(
      () => HomeController(repository: Get.find<ItemRepository>()),
    );
  }
}