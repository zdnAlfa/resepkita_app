import 'package:get/get.dart';

class SavedController extends GetxController {
  final savedItems = [].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadSavedItems();
  }

  Future<void> loadSavedItems() async {
    // Stub - nanti stream dari Cloud Firestore
  }

  Future<void> deleteItem(String id) async {
    // Stub - nanti delete dari Firestore
  }
}