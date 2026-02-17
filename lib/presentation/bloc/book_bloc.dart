import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/book_repository.dart';
import 'book_event.dart';
import 'book_state.dart';

class BookBloc extends Bloc<BookEvent, BookState> {
  final BookRepository repository;

  BookBloc({required this.repository}) : super(const BookInitial()) {
    on<LoadBooks>(_onLoadBooks);
    on<SearchBooks>(_onSearchBooks);
    on<LoadBookById>(_onLoadBookById);
    on<LoadBookByQRCode>(_onLoadBookByQRCode);
    on<BorrowBook>(_onBorrowBook);
    on<ReturnBook>(_onReturnBook);
  }

  // ===================== LOAD BOOKS =====================

  Future<void> _onLoadBooks(
      LoadBooks event,
      Emitter<BookState> emit,
      ) async {
    emit(const BookLoading());

    await emit.forEach(
      repository.getBooks(),
      onData: (result) {
        return result.fold(
              (failure) => BookError(failure.message),
              (books) => BooksLoaded(books),
        );
      },
      onError: (error, _) =>
          BookError('Xatolik yuz berdi: ${error.toString()}'),
    );
  }

  // ===================== SEARCH =====================

  Future<void> _onSearchBooks(
      SearchBooks event,
      Emitter<BookState> emit,
      ) async {
    if (event.query.isEmpty) {
      add(const LoadBooks());
      return;
    }

    emit(const BookLoading());

    await emit.forEach(
      repository.searchBooks(event.query),
      onData: (result) {
        return result.fold(
              (failure) => BookError(failure.message),
              (books) => BookSearchLoaded(books, event.query),
        );
      },
      onError: (error, _) =>
          BookError('Qidiruvda xatolik: ${error.toString()}'),
    );
  }

  // ===================== LOAD BY ID =====================

  Future<void> _onLoadBookById(
      LoadBookById event,
      Emitter<BookState> emit,
      ) async {
    emit(const BookLoading());

    final result = await repository.getBookById(event.bookId);

    result.fold(
          (failure) => emit(BookError(failure.message)),
          (book) => emit(BookDetailLoaded(book)),
    );
  }

  // ===================== LOAD BY QR =====================

  Future<void> _onLoadBookByQRCode(
      LoadBookByQRCode event,
      Emitter<BookState> emit,
      ) async {
    emit(const BookLoading());

    final result = await repository.getBookByQRCode(event.qrCode);

    result.fold(
          (failure) => emit(BookError(failure.message)),
          (book) => emit(BookDetailLoaded(book)),
    );
  }

  // ===================== BORROW =====================

  Future<void> _onBorrowBook(
      BorrowBook event,
      Emitter<BookState> emit,
      ) async {
    final result = await repository.borrowBook(
      event.bookId,
      event.userId,
    );

    result.fold(
          (failure) => emit(BookError(failure.message)),
          (_) {
        emit(const BookActionSuccess('Kitob muvaffaqiyatli bronlandi'));
        add(const LoadBooks());
      },
    );
  }

  // ===================== RETURN =====================

  Future<void> _onReturnBook(
      ReturnBook event,
      Emitter<BookState> emit,
      ) async {
    final result = await repository.returnBook(
      event.bookId,
      event.userId,
    );

    result.fold(
          (failure) => emit(BookError(failure.message)),
          (_) {
        emit(const BookActionSuccess('Kitob muvaffaqiyatli qaytarildi'));
        add(const LoadBooks());
      },
    );
  }
}
