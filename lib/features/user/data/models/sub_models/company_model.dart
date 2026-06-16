
import 'package:clean_arch_v2/core/database/api/end_points.dart';
import 'package:clean_arch_v2/features/user/data/models/sub_models/address_model.dart';

class CompanyModel {
  final String? department;
  final String? name;
  final String? title;
  final AddressModel? address;

  CompanyModel({this.department, this.name, this.title, this.address});

  factory CompanyModel.fromJson(Map<String, dynamic> json) => CompanyModel(
    department: json[ApiKeys.department],
    name: json[ApiKeys.name],
    title: json[ApiKeys.title],
    address: json[ApiKeys.address] == null
        ? null
        : AddressModel.fromJson(json[ApiKeys.address]),
  );

  Map<String, dynamic> toJson() => {
    ApiKeys.department: department,
    ApiKeys.name: name,
    ApiKeys.title: title,
    ApiKeys.address: address?.toJson(),
  };
}
