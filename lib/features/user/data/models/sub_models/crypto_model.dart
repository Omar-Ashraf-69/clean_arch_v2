
import 'package:clean_arch_v2/core/database/api/end_points.dart';

class CryptoModel {
  final String? coin;
  final String? wallet;
  final String? network;

  CryptoModel({this.coin, this.wallet, this.network});
  factory CryptoModel.fromJson(Map<String, dynamic> json) => CryptoModel(
    coin: json[ApiKeys.coin],
    wallet: json[ApiKeys.wallet],
    network: json[ApiKeys.network],
  );

  Map<String, dynamic> toJson() => {
    ApiKeys.coin: coin,
    ApiKeys.wallet: wallet,
    ApiKeys.network: network,
  };
}

