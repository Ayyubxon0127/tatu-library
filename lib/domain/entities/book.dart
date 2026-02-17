import 'package:equatable/equatable.dart';

class Book extends Equatable {
  final String id;
  final String title;
  final String author;
  final String category;
  final String imageUrl;
  final bool isAvailable;
  final String qrCode;
  final String description;
  final String publishYear;
  final int totalCopies;
  final int availableCopies;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.imageUrl,
    required this.isAvailable,
    required this.qrCode,
    this.description = '',
    this.publishYear = '',
    this.totalCopies = 1,
    this.availableCopies = 1,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        author,
        category,
        imageUrl,
        isAvailable,
        qrCode,
        description,
        publishYear,
        totalCopies,
        availableCopies,
      ];
}
