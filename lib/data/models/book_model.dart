import '../../domain/entities/book.dart';

class BookModel extends Book {
  const BookModel({
    required super.id,
    required super.title,
    required super.author,
    required super.category,
    required super.imageUrl,
    required super.isAvailable,
    required super.qrCode,
    super.description,
    super.publishYear,
    super.totalCopies,
    super.availableCopies,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      author: json['author'] ?? '',
      category: json['category'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      isAvailable: json['isAvailable'] ?? true,
      qrCode: json['qrCode'] ?? '',
      description: json['description'] ?? '',

      // 🔥 publishYear STRING qaytaramiz
      publishYear: json['publishYear']?.toString() ?? '',

      totalCopies: _parseInt(json['totalCopies'], defaultValue: 1),
      availableCopies: _parseInt(json['availableCopies'], defaultValue: 1),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'category': category,
      'imageUrl': imageUrl,
      'isAvailable': isAvailable,
      'qrCode': qrCode,
      'description': description,
      'publishYear': publishYear,
      'totalCopies': totalCopies,
      'availableCopies': availableCopies,
    };
  }

  factory BookModel.fromEntity(Book book) {
    return BookModel(
      id: book.id,
      title: book.title,
      author: book.author,
      category: book.category,
      imageUrl: book.imageUrl,
      isAvailable: book.isAvailable,
      qrCode: book.qrCode,
      description: book.description,
      publishYear: book.publishYear,
      totalCopies: book.totalCopies,
      availableCopies: book.availableCopies,
    );
  }

  static int _parseInt(dynamic value, {int defaultValue = 0}) {
    if (value == null) return defaultValue;
    if (value is int) return value;
    if (value is String) {
      return int.tryParse(value) ?? defaultValue;
    }
    return defaultValue;
  }
}
