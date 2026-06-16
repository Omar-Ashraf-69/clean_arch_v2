import 'package:clean_arch_v2/core/connection/internet_connection.dart';
import 'package:clean_arch_v2/core/database/api/dio_consumer.dart';
import 'package:clean_arch_v2/core/database/cache/cache_helper.dart';
import 'package:clean_arch_v2/features/user/data/datasource/local_data_source.dart';
import 'package:clean_arch_v2/features/user/data/datasource/remote_data_source.dart';
import 'package:clean_arch_v2/features/user/data/repos/get_user_repo_impl.dart';
import 'package:data_connection_checker_tv/data_connection_checker.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void init() {
  getIt.registerLazySingleton<DioConsumer>(() => DioConsumer(dio: Dio()));
  getIt.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSource(api: getIt<DioConsumer>()),
  );
  getIt.registerSingleton<CacheHelper>(CacheHelper());
  getIt.registerLazySingleton<LocalDataSource>(
    () => LocalDataSource(cach: getIt<CacheHelper>()),
  );
  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfo(networkConection: DataConnectionChecker()),
  );
  getIt.registerLazySingleton<GetUserRepoImpl>(
    () => GetUserRepoImpl(
      network: getIt<NetworkInfo>(),
      localDataSource: getIt<LocalDataSource>(),
      remoteDataSource: getIt<RemoteDataSource>(),
    ),
  );
}
