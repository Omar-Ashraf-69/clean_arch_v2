
import 'package:clean_arch_v2/core/database/api/end_points.dart';

class CoordinatesModel {
  final double? lat;
  final double? lng;

  CoordinatesModel({this.lat, this.lng});
  factory CoordinatesModel.fromJson(Map<String, dynamic> json) =>
      CoordinatesModel(
        lat: json[ApiKeys.lat]?.toDouble(),
        lng: json[ApiKeys.lng]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {ApiKeys.lat: lat, ApiKeys.lng: lng};
}
