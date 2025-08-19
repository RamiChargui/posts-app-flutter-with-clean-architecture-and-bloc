import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_app/core/network/network_info.dart';
import 'package:shop_app/features/postes/data/datasources/post_local_data_source.dart';
import 'package:shop_app/features/postes/data/datasources/post_remote_data_source.dart';
import 'package:shop_app/features/postes/data/repositories/post_repository_impl.dart';
import 'package:shop_app/features/postes/domain/repositories/posts_repository.dart';
import 'package:shop_app/features/postes/domain/usecases/add_post.dart';
import 'package:shop_app/features/postes/domain/usecases/delete_post.dart';
import 'package:shop_app/features/postes/domain/usecases/get_all_posts.dart';
import 'package:shop_app/features/postes/domain/usecases/update_post.dart';
import 'package:shop_app/features/postes/presentation/bloc/posts/posts_bloc.dart';
import 'package:shop_app/features/postes/presentation/bloc/posts_requests/add_delete_update_posts_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
//! Features -posts

//Bloc

  sl.registerFactory(() => PostsBloc(getAllPosts: sl()));
  sl.registerFactory(
    () => AddDeleteUpdatePostsBloc(
      addPost: sl(),
      updatePost: sl(),
      deletePost: sl(),
    ),
  );

//UseCases
  sl.registerLazySingleton(() => GetAllPostsUseCase(sl()));
  sl.registerLazySingleton(() => AddPostUseCase(sl()));
  sl.registerLazySingleton(() => UpdatePostUseCase(sl()));
  sl.registerLazySingleton(() => DeletePostUseCase(sl()));

//Repository
  sl.registerLazySingleton<PostsRepository>(
    () => PostsRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

//DataSources

  sl.registerLazySingleton<RemoteDataSource>(
      () => RemoteDataSourceImpl(client: sl()));
  sl.registerLazySingleton<LocalDataSource>(
      () => LocalDataSourceImpl(sharedPreferences: sl()));

//!core

  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

//!External
  final sharedPreferences = await SharedPreferences.getInstance();

  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => InternetConnectionChecker());
}
