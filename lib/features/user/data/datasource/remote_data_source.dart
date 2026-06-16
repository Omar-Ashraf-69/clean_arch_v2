import 'package:clean_arch_v2/core/database/api/api_consumer.dart';
import 'package:clean_arch_v2/core/database/api/end_points.dart';
import 'package:clean_arch_v2/core/params/params.dart';
import 'package:clean_arch_v2/features/user/data/models/user_model.dart';

class RemoteDataSource {
  final ApiConsumer api;

  RemoteDataSource({required this.api});

  Future<UserModel>getUser({required UserParams params}) async {
    final reponse = await api.get("${EndPoints.userPath}/${params.id}");
    return UserModel.fromJson(reponse);
  }
}
