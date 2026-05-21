import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import '../../features/posts/data/datasources/post_remote_datasource.dart';
import '../../features/posts/data/repositories/post_repository_impl.dart';
import '../../features/posts/domain/usecases/get_posts.dart';
import '../../features/posts/presentation/bloc/post_bloc.dart';

final sl = GetIt.instance;

void init() {
  sl.registerLazySingleton(() => Dio());

  sl.registerLazySingleton(
    () => PostRemoteDataSource(sl()),
  );

  sl.registerLazySingleton(
    () => PostRepositoryImpl(sl()),
  );

  sl.registerLazySingleton(
    () => GetPosts(sl()),
  );

  sl.registerFactory(
    () => PostBloc(sl()),
  );
}



