import 'package:cloud_firestore/cloud_firestore.dart' show FirebaseException;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/services/firestore_service.dart';
import '../../../data/models/item_model.dart';
import '../../../routes/app_routes.dart';

class DetailController extends GetxController {
  // APA: Snapshot argumen route, dibekukan sekali di onInit.
  // KENAPA: Get.arguments bisa berubah saat dialog dibuka (bug kemarin).
  // late final = diisi sekali, tidak bisa diubah lagi -> imun dari race condition.
  late final MealModel? meal;

  final noteController = TextEditingController();
  final isSaving = false.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    meal = args is MealModel ? args : null;
  }

  @override
  void onClose() {
    noteController.dispose(); // KENAPA: cegah memory leak TextEditingController
    super.onClose();
  }

  void promptSaveNote(BuildContext context) {
    // GUARD 1: data resep harus valid sebelum dialog dibuka
    if (meal == null) {
      _showError('Data resep tidak valid.');
      return;
    }

    // GUARD 2: login DULU, sebelum user capek ngetik catatan.
    // UX: jangan tolak user di akhir proses, tolak di awal.
    if (!AuthService.to.isLoggedIn.value) {
      Get.snackbar('Perlu Login', 'Login dulu untuk menyimpan resep.',
          backgroundColor: Colors.orange, colorText: Colors.white);
      Get.toNamed(Routes.LOGIN);
      return;
    }

    noteController.clear();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Simpan ke Menu'),
        content: TextField(
          controller: noteController,
          maxLines: 3,
          maxLength: 200, // batasi input: cegah dokumen bengkak & UI rusak
          decoration: const InputDecoration(
            hintText: 'Contoh: Masak hari Minggu, beli bumbu di pasar.',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            // Navigator.pop(dialogContext) menarget dialog INI saja.
            // Get.back() polos bisa nyasar nutup halaman kalau timing async.
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          Obx(() => ElevatedButton(
            onPressed: isSaving.value ? null : () => _saveNote(dialogContext),
            child: isSaving.value
                ? const SizedBox(
                    width: 16, height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Simpan'),
          )),
        ],
      ),
    );
  }

  Future<void> _saveNote(BuildContext dialogContext) async {
    // Guard re-entrancy: tap ganda super cepat tidak boleh dobel tulis
    if (isSaving.value) return;

    final selectedMeal = meal; // capture lokal: konsisten selama proses async
    if (selectedMeal == null) {
      _showError('Data resep tidak valid.');
      return;
    }

    // Lapis kedua: sesi bisa saja habis saat dialog terbuka (defense in depth)
    if (!AuthService.to.isLoggedIn.value) {
      if (dialogContext.mounted) Navigator.pop(dialogContext);
      Get.toNamed(Routes.LOGIN);
      return;
    }

    isSaving.value = true;
    try {
      await FirestoreService.to.addNote(
        selectedMeal,
        noteController.text.trim(), // trim: spasi doang bukan catatan
      );

      // KUNCI: pop HANYA kalau dialog masih hidup.
      // Kalau user keburu Batal, ini mencegah halaman Detail ikut tertutup.
      if (dialogContext.mounted) Navigator.pop(dialogContext);

      Get.snackbar('Berhasil', 'Resep disimpan ke catatan Anda.',
          backgroundColor: Colors.green, colorText: Colors.white,
          onTap: (_) => Get.toNamed(Routes.SAVED)); // tap snackbar = lihat catatan
    } catch (e) {
      // Log teknis buat KAMU (Debug Console), bukan buat user.
      debugPrint('addNote gagal: $e');
      _showError(_friendlyError(e));
    } finally {
      isSaving.value = false; // di finally: tombol tidak terkunci permanen saat error
    }
  }

  // APA: Penerjemah kode error Firebase -> bahasa manusia.
  // KENAPA: prinsip error handling, jangan ekspos detail sistem ke end user.
  String _friendlyError(Object e) {
    if (e is FirebaseException) {
      switch (e.code) {
        case 'permission-denied':
          return 'Akses ditolak. Coba logout lalu login ulang.';
        case 'unavailable':
          return 'Server sedang sibuk. Coba lagi sebentar.';
        case 'deadline-exceeded':
          return 'Koneksi lambat. Coba lagi.';
      }
    }
    return 'Gagal menyimpan catatan. Coba lagi.';
  }

  void _showError(String message) {
    Get.snackbar('Gagal', message,
        backgroundColor: Colors.red, colorText: Colors.white);
  }
}