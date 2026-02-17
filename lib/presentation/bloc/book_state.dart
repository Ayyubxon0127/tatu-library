import 'package:equatable/equatable.dart';
import '../../domain/entities/book.dart';

abstract class BookState extends Equatable {
  const BookState();

  @override
  List<Object?> get props => [];
}

class BookInitial extends BookState {
  const BookInitial();
}

class BookLoading extends BookState {
  const BookLoading();
}

class BooksLoaded extends BookState {
  final List<Book> books;

  const BooksLoaded(this.books);

  @override
  List<Object?> get props => [books];
}

class BookDetailLoaded extends BookState {
  final Book book;

  const BookDetailLoaded(this.book);

  @override
  List<Object?> get props => [book];
}

class BookSearchLoaded extends BookState {
  final List<Book> books;
  final String query;

  const BookSearchLoaded(this.books, this.query);

  @override
  List<Object?> get props => [books, query];
}

class BookActionSuccess extends BookState {
  final String message;

  const BookActionSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class BookError extends BookState {
  final String message;

  const BookError(this.message);

  @override
  List<Object?> get props => [message];
}
