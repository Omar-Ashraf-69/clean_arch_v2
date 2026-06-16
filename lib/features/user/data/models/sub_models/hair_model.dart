import 'package:clean_arch_v2/core/database/api/end_points.dart';

class HairModel {
  final String? color;
  final String? type;

  HairModel({this.color, this.type});
  factory HairModel.fromJson(Map<String, dynamic> json) =>
      HairModel(color: json[ApiKeys.color], type: json[ApiKeys.type]);

  Map<String, dynamic> toJson() => {ApiKeys.color: color, ApiKeys.type: type};
}
