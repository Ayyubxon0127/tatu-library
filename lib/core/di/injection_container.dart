import 'package:get_it/get_it.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tatu_library/data/datasources/book_remote_datasource.dart';
import 'package:tatu_library/data/repositories/book_repository_impl.dart';
import 'package:tatu_library/domain/repositories/book_repository.dart';
import 'package:tatu_library/presentation/bloc/book_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // BLoC - diplom loyihangiz uchun asosiy biznes mantiq
  sl.registerFactory(
        () => BookBloc(repository: sl()),
  );

  // Repository
  sl.registerLazySingleton<BookRepository>(
        () => BookRepositoryImpl(remoteDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<BookRemoteDataSource>(
        () => BookRemoteDataSourceImpl(firestore: sl()),
  );

  // External - Firebase xizmatlari
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  sl.registerLazySingleton(() => FirebaseAuth.instance);
}