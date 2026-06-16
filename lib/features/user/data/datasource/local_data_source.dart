import 'dart:convert';

import 'package:clean_arch_v2/core/database/cache/cache_helper.dart';
import 'package:clean_arch_v2/core/errors/expentions.dart';
import 'package:clean_arch_v2/features/user/data/models/user_model.dart';

class LocalDataSource {
  final CacheHelper cach;

  LocalDataSource({required this.cach});
  final String key = "CachedUser";
  Future<UserModel> getUser() {
    String? user = cach.getDataString(key: key);
    if (user != null) {
      return Future.value(UserModel.fromJson(json.decode(user)));
    } else {
      throw CacheExeption(errorMessage: "No InterNet Connection");
    }
  }

  void saveUser({required UserModel user}) async {
    bool status = await cach.saveData(
      key: key,
      value: json.encode(user.toJson()),
    );
    if (status == false) {
      throw CacheExeption(errorMessage: "Failed to cash user");
    }
  }
}
