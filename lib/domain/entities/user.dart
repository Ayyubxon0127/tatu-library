import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String name;
  final String studentId;
  final String email;
  final List<String> borrowedBooks;
  final String photoUrl;
  final String faculty;
  final String course;

  const User({
    required this.id,
    required this.name,
    required this.studentId,
    required this.email,
    this.borrowedBooks = const [],
    this.photoUrl = '',
    this.faculty = '',
    this.course = '',
  });

  @override
  List<Object?> get props => [
        id,
        name,
        studentId,
        email,
        borrowedBooks,
        photoUrl,
        faculty,
        course,
      ];
}
