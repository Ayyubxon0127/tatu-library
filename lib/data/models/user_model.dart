import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.studentId,
    required super.email,
    super.borrowedBooks,
    super.photoUrl,
    super.faculty,
    super.course,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      studentId: json['studentId'] as String? ?? '',
      email: json['email'] as String? ?? '',
      borrowedBooks: (json['borrowedBooks'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      photoUrl: json['photoUrl'] as String? ?? '',
      faculty: json['faculty'] as String? ?? '',
      course: json['course'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'studentId': studentId,
      'email': email,
      'borrowedBooks': borrowedBooks,
      'photoUrl': photoUrl,
      'faculty': faculty,
      'course': course,
    };
  }

  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      name: user.name,
      studentId: user.studentId,
      email: user.email,
      borrowedBooks: user.borrowedBooks,
      photoUrl: user.photoUrl,
      faculty: user.faculty,
      course: user.course,
    );
  }
}
