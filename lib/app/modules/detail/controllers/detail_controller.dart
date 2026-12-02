import 'package:get/get.dart';

class DetailController extends GetxController {
  // Nanti terima argument item dari Get.arguments
  var itemData;

  @override
  void onInit() {
    super.onInit();
    itemData = Get.arguments;
  }

  Future<void> saveToAccount() async {
    // Stub - nanti simpan ke Cloud Firestore
  }
}