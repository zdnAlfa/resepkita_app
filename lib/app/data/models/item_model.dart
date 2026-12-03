import 'package:cloud_firestore/cloud_firestore.dart';

// TUJUAN: Menyimpan data resep dari TheMealDB
// UNTUK APA: Menerjemahkan JSON API jadi object Dart yang bisa dipake di UI
// DARI MANA: Struktur JSON TheMealDB API
// MASALAH POTENSIAL: TheMealDB bisa return null kalau search nggak ketemu!

class MealModel {
  final String id;
  final String title;
  final String category;
  final String area; // Area asal masakan (Indonesian, Thai, dll)
  final String imageUrl;
  final String instructions;

  MealModel({
    required this.id,
    required this.title,
    required this.category,
    required this.area,
    required this.imageUrl,
    required this.instructions,
  });

  // Factory constructor untuk parse JSON
  // FALLBACK ?? '' WAJIB! TheMealDB sering kirim null
  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: (json['idMeal'] ?? '').toString(),
      title: json['strMeal'] ?? 'Tanpa Judul',
      category: json['strCategory'] ?? 'Umum',
      area: json['strArea'] ?? 'Unknown',
      imageUrl: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'] ?? 'Belum ada instruksi.',
    );
  }

  // Convert ke Map untuk simpan di Firestore nanti
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'area': area,
      'imageUrl': imageUrl,
      'instructions': instructions,
    };
  }
}

// Model untuk Note/Catatan yang disimpan di Firestore
class NoteModel {
  final String id;
  final String mealId;
  final String mealTitle;
  final String mealImageUrl;
  final String note; // Catatan pribadi user
  final DateTime createdAt;

  NoteModel({
    required this.id,
    required this.mealId,
    required this.mealTitle,
    required this.mealImageUrl,
    required this.note,
    required this.createdAt,
  });

  factory NoteModel.fromFirestore(Map<String, dynamic> json, String id) {
    return NoteModel(
      id: id,
      mealId: json['mealId'] ?? '',
      mealTitle: json['mealTitle'] ?? '',
      mealImageUrl: json['mealImageUrl'] ?? '',
      note: json['note'] ?? '',
      createdAt: (json['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'mealId': mealId,
      'mealTitle': mealTitle,
      'mealImageUrl': mealImageUrl,
      'note': note,
      'createdAt': createdAt,
    };
  }
}