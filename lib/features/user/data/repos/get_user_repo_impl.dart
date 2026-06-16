import 'package:clean_arch_v2/core/connection/internet_connection.dart';
import 'package:clean_arch_v2/core/errors/expentions.dart';
import 'package:clean_arch_v2/core/errors/failure.dart';
import 'package:clean_arch_v2/core/params/params.dart';
import 'package:clean_arch_v2/features/user/data/datasource/local_data_source.dart';
import 'package:clean_arch_v2/features/user/data/datasource/remote_data_source.dart';
import 'package:clean_arch_v2/features/user/domain/entities/user_entity.dart';
import 'package:clean_arch_v2/features/user/domain/repos/get_user_repo.dart';
import 'package:dartz/dartz.dart';

class GetUserRepoImpl extends GetUserRepo {
  final Conneciton network;
  final RemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;

  GetUserRepoImpl({
    required this.network,
    required this.remoteDataSource,
    required this.localDataSource,
  });
  @override
  Future<Either<Failure, UserEntity>> getUser({
    required UserParams params,
  }) async {
    if (await network.isConnected) {
      try {
        final response = await remoteDataSource.getUser(params: params);
        localDataSource.saveUser(user: response);
        return right(response);
      } on ServerException catch (e) {
        return left(Failure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      try {
        final response = await localDataSource.getUser();
        return right(response);
      } on CacheExeption catch (e) {
        return left(Failure(errMessage: e.errorMessage));
      }
    }
  }
}
