import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/book.dart';
import '../../domain/repositories/book_repository.dart';
import '../datasources/book_remote_datasource.dart';

class BookRepositoryImpl implements BookRepository {
  final BookRemoteDataSource remoteDataSource;

  BookRepositoryImpl({required this.remoteDataSource});

  @override
  Stream<Either<Failure, List<Book>>> getBooks() async* {
    try {
      await for (final books in remoteDataSource.getBooks()) {
        yield Right(books);
      }
    } catch (e) {
      yield Left(ServerFailure('Kitoblarni yuklashda xatolik: ${e.toString()}'));
    }
  }

  @override
  Stream<Either<Failure, List<Book>>> searchBooks(String query) async* {
    try {
      if (query.isEmpty) {
        yield const Right([]);
        return;
      }
      
      await for (final books in remoteDataSource.searchBooks(query)) {
        yield Right(books);
      }
    } catch (e) {
      yield Left(ServerFailure('Qidiruvda xatolik: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Book>> getBookById(String id) async {
    try {
      final book = await remoteDataSource.getBookById(id);
      return Right(book);
    } catch (e) {
      return Left(ServerFailure('Kitobni yuklashda xatolik: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Book>> getBookByQRCode(String qrCode) async {
    try {
      final book = await remoteDataSource.getBookByQRCode(qrCode);
      return Right(book);
    } catch (e) {
      return Left(ServerFailure('QR kod orqali kitobni yuklashda xatolik: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> borrowBook(String bookId, String userId) async {
    try {
      final bookResult = await getBookById(bookId);
      
      return bookResult.fold(
        (failure) => Left(failure),
        (book) async {
          if (!book.isAvailable || book.availableCopies <= 0) {
            return const Left(ValidationFailure('Kitob mavjud emas'));
          }

          final newAvailableCopies = book.availableCopies - 1;
          final newIsAvailable = newAvailableCopies > 0;

          await remoteDataSource.updateBookAvailability(
            bookId,
            newIsAvailable,
            newAvailableCopies,
          );

          return const Right(null);
        },
      );
    } catch (e) {
      return Left(ServerFailure('Kitobni bronlashda xatolik: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> returnBook(String bookId, String userId) async {
    try {
      final bookResult = await getBookById(bookId);
      
      return bookResult.fold(
        (failure) => Left(failure),
        (book) async {
          final newAvailableCopies = book.availableCopies + 1;
          final newIsAvailable = true;

          await remoteDataSource.updateBookAvailability(
            bookId,
            newIsAvailable,
            newAvailableCopies,
          );

          return const Right(null);
        },
      );
    } catch (e) {
      return Left(ServerFailure('Kitobni qaytarishda xatolik: ${e.toString()}'));
    }
  }
}
