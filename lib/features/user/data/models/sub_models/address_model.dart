
import 'package:clean_arch_v2/core/database/api/end_points.dart';
import 'package:clean_arch_v2/features/user/data/models/sub_models/coordinates_model.dart';
import 'package:clean_arch_v2/features/user/domain/entities/sub_entities/address_entity.dart';

class AddressModel extends AddressEntity {
  final String? address;
  final String? state;
  final String? stateCode;
  final String? postalCode;
  final CoordinatesModel? coordinates;
  final String? country;

  AddressModel({
    this.address,
    this.state,
    this.stateCode,
    this.postalCode,
    this.coordinates,
    this.country,
    required super.city,
  });
  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
    address: json[ApiKeys.address],
    city: json[ApiKeys.city],
    state: json[ApiKeys.state],
    stateCode: json[ApiKeys.stateCode],
    postalCode: json[ApiKeys.postalCode],
    coordinates: json[ApiKeys.coordinates] == null
        ? null
        : CoordinatesModel.fromJson(json[ApiKeys.coordinates]),
    country: json[ApiKeys.country],
  );

  Map<String, dynamic> toJson() => {
    ApiKeys.address: address,
    ApiKeys.city: city,
    ApiKeys.state: state,
    ApiKeys.stateCode: stateCode,
    ApiKeys.postalCode: postalCode,
    ApiKeys.coordinates: coordinates?.toJson(),
    ApiKeys.country: country,
  };
}
