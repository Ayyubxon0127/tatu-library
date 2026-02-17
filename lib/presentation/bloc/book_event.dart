import 'package:equatable/equatable.dart';

abstract class BookEvent extends Equatable {
  const BookEvent();

  @override
  List<Object?> get props => [];
}

class LoadBooks extends BookEvent {
  const LoadBooks();
}

class SearchBooks extends BookEvent {
  final String query;

  const SearchBooks(this.query);

  @override
  List<Object?> get props => [query];
}

class LoadBookById extends BookEvent {
  final String bookId;

  const LoadBookById(this.bookId);

  @override
  List<Object?> get props => [bookId];
}

class LoadBookByQRCode extends BookEvent {
  final String qrCode;

  const LoadBookByQRCode(this.qrCode);

  @override
  List<Object?> get props => [qrCode];
}

class BorrowBook extends BookEvent {
  final String bookId;
  final String userId;

  const BorrowBook({
    required this.bookId,
    required this.userId,
  });

  @override
  List<Object?> get props => [bookId, userId];
}

class ReturnBook extends BookEvent {
  final String bookId;
  final String userId;

  const ReturnBook({
    required this.bookId,
    required this.userId,
  });

  @override
  List<Object?> get props => [bookId, userId];
}
