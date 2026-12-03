import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../data/models/item_model.dart';

// TUJUAN: Mengelola semua operasi baca/tulis ke Cloud Firestore.
// UNTUK APA: Memisahkan logika database dari Controller (Separation of Concerns).
// DARI MANA: Firebase Cloud Firestore SDK.
// MASALAH POTENSIAL: Jika path database tidak menggunakan UID user, data antar user akan tercampur (Fatal Security Flaw / IDOR).
class FirestoreService extends GetxService {
  static FirestoreService get to => Get.find<FirestoreService>();
  
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Helper untuk mendapatkan referensi koleksi notes milik user yang sedang login
  // INI WAJIB! Mencegah User A membaca/menghapus notes User B.
  CollectionReference get _userNotes {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw Exception('User belum login!');
    return _db.collection('users').doc(uid).collection('notes');
  }

  // CREATE: Simpan resep ke Firestore
  Future<String> addNote(MealModel meal, String noteText) async {
    final docRef = await _userNotes.add({
      'mealId': meal.id,
      'mealTitle': meal.title,
      'mealImageUrl': meal.imageUrl,
      'note': noteText,
      'createdAt': FieldValue.serverTimestamp(),
    });
    // Return ID dokumen jika dibutuhkan
    return docRef.id; 
  }

  // READ: Ambil semua notes user secara real-time
  Stream<List<NoteModel>> getNotesStream() {
    return _userNotes.orderBy('createdAt', descending: true).snapshots().map(
      (snapshot) => snapshot.docs.map((doc) {
        return NoteModel.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
      }).toList(),
    );
  }

  // DELETE: Hapus note berdasarkan ID
  Future<void> deleteNote(String noteId) async {
    await _userNotes.doc(noteId).delete();
  }
}