import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../models/book_model.dart';

abstract class BookRemoteDataSource {
  Stream<List<BookModel>> getBooks();
  Stream<List<BookModel>> searchBooks(String query);
  Future<BookModel> getBookById(String id);
  Future<BookModel> getBookByQRCode(String qrCode);
  Future<void> updateBookAvailability(String bookId, bool isAvailable, int availableCopies);
}

class BookRemoteDataSourceImpl implements BookRemoteDataSource {
  final FirebaseFirestore firestore;

  BookRemoteDataSourceImpl({required this.firestore});

  @override
  Stream<List<BookModel>> getBooks() {
    return firestore
        .collection(AppConstants.booksCollection)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => BookModel.fromJson({
                'id': doc.id,
                ...doc.data(),
              }))
          .toList();
    });
  }

  @override
  Stream<List<BookModel>> searchBooks(String query) {
    final searchLower = query.toLowerCase();
    
    return firestore
        .collection(AppConstants.booksCollection)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => BookModel.fromJson({
                'id': doc.id,
                ...doc.data(),
              }))
          .where((book) =>
              book.title.toLowerCase().contains(searchLower) ||
              book.author.toLowerCase().contains(searchLower) ||
              book.category.toLowerCase().contains(searchLower))
          .toList();
    });
  }

  @override
  Future<BookModel> getBookById(String id) async {
    try {
      final doc = await firestore
          .collection(AppConstants.booksCollection)
          .doc(id)
          .get();

      if (!doc.exists) {
        throw Exception('Kitob topilmadi');
      }

      return BookModel.fromJson({
        'id': doc.id,
        ...doc.data()!,
      });
    } catch (e) {
      throw Exception('Kitobni yuklashda xatolik: $e');
    }
  }

  @override
  Future<BookModel> getBookByQRCode(String qrCode) async {
    try {
      final querySnapshot = await firestore
          .collection(AppConstants.booksCollection)
          .where('qrCode', isEqualTo: qrCode)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        throw Exception('QR kod bilan kitob topilmadi');
      }

      final doc = querySnapshot.docs.first;
      return BookModel.fromJson({
        'id': doc.id,
        ...doc.data(),
      });
    } catch (e) {
      throw Exception('QR kod orqali kitobni yuklashda xatolik: $e');
    }
  }

  @override
  Future<void> updateBookAvailability(
    String bookId,
    bool isAvailable,
    int availableCopies,
  ) async {
    try {
      await firestore.collection(AppConstants.booksCollection).doc(bookId).update({
        'isAvailable': isAvailable,
        'availableCopies': availableCopies,
      });
    } catch (e) {
      throw Exception('Kitob holatini yangilashda xatolik: $e');
    }
  }
}
