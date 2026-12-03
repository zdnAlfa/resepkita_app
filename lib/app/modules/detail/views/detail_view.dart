import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    // Handle jika user masuk detail tanpa argument (misal lewat deep link yang salah)
    if (controller.meal == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Data resep tidak ditemukan.')),
      );
    }

    final meal = controller.meal!;

    return Scaffold(
      appBar: AppBar(title: Text(meal.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar dengan error & loading builder
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                meal.imageUrl,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 250, color: Colors.grey[300],
                  child: const Icon(Icons.broken_image, size: 50),
                ),
                loadingBuilder: (_, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 250, color: Colors.grey[300],
                    child: const Center(child: CircularProgressIndicator()),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            
            // Info Kategori & Area
            Row(
              children: [
                Chip(label: Text(meal.category), backgroundColor: Colors.orange[100]),
                const SizedBox(width: 8),
                Chip(label: Text(meal.area), backgroundColor: Colors.blue[100]),
              ],
            ),
            const SizedBox(height: 16),

            // Instruksi Memasak
            const Text('CARA MEMASAK:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(meal.instructions, style: const TextStyle(fontSize: 14, height: 1.5)),
            const SizedBox(height: 24),

            // Tombol Simpan (Akan dicegat AuthMiddleware jika belum login saat masuk Saved, 
            // tapi untuk aksi simpan langsung, kita panggil dialog)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () => controller.promptSaveNote(context),
                icon: const Icon(Icons.bookmark_add),
                label: const Text('Simpan ke Menu Saya', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              ),
            )
          ],
        ),
      ),
    );
  }
}