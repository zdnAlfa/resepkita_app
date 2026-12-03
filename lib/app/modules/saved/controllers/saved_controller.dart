import 'package:get/get.dart';
import '../../../core/services/firestore_service.dart';
import '../../../data/models/item_model.dart';
import 'package:flutter/material.dart';

class SavedController extends GetxController {
  // Menggunakan Stream agar data update real-time tanpa perlu refresh manual
  late final Stream<List<NoteModel>> notesStream;
  final isDeleting = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Inisialisasi stream dari FirestoreService
    notesStream = FirestoreService.to.getNotesStream();
  }

  Future<void> deleteNote(String noteId) async {
    isDeleting.value = true;
    try {
      await FirestoreService.to.deleteNote(noteId);
      Get.snackbar('Terhapus', 'Catatan berhasil dihapus', backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      Get.snackbar('Gagal', 'Gagal menghapus: $e', backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isDeleting.value = false;
    }
  }
}