import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/book.dart';

abstract class BookRepository {
  Stream<Either<Failure, List<Book>>> getBooks();
  Stream<Either<Failure, List<Book>>> searchBooks(String query);
  Future<Either<Failure, Book>> getBookById(String id);
  Future<Either<Failure, Book>> getBookByQRCode(String qrCode);
  Future<Either<Failure, void>> borrowBook(String bookId, String userId);
  Future<Either<Failure, void>> returnBook(String bookId, String userId);
}
