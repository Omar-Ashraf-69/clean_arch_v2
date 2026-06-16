import 'package:clean_arch_v2/core/database/api/end_points.dart';
import 'package:clean_arch_v2/features/user/data/models/sub_models/address_model.dart';
import 'package:clean_arch_v2/features/user/data/models/sub_models/bank_model.dart';
import 'package:clean_arch_v2/features/user/data/models/sub_models/company_model.dart';
import 'package:clean_arch_v2/features/user/data/models/sub_models/crypto_model.dart';
import 'package:clean_arch_v2/features/user/data/models/sub_models/hair_model.dart';
import 'package:clean_arch_v2/features/user/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  final String? maidenName;
  final int? age;
  final String? gender;
  final String? username;
  final String? password;
  final String? birthDate;
  final String? image;
  final String? bloodGroup;
  final double? height;
  final double? weight;
  final String? eyeColor;
  final HairModel? hair;
  final String? ip;
  final String? macAddress;
  final String? university;
  final BankModel? bank;
  final CompanyModel? company;
  final String? ein;
  final String? ssn;
  final String? userAgent;
  final CryptoModel? crypto;
  final String? role;

  UserModel({
    this.maidenName,
    this.age,
    this.gender,
    this.username,
    this.password,
    this.birthDate,
    this.image,
    this.bloodGroup,
    this.height,
    this.weight,
    this.eyeColor,
    this.hair,
    this.ip,
    this.macAddress,
    this.university,
    this.bank,
    this.company,
    this.ein,
    this.ssn,
    this.userAgent,
    this.crypto,
    this.role,
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.email,
    required super.phone,
    required super.address,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json[ApiKeys.id],
    firstName: json[ApiKeys.firstName],
    lastName: json[ApiKeys.lastName],
    maidenName: json[ApiKeys.maidenName],
    age: json[ApiKeys.age],
    gender: json[ApiKeys.gender],
    email: json[ApiKeys.email],
    phone: json[ApiKeys.phone],
    username: json[ApiKeys.username],
    password: json[ApiKeys.password],
    birthDate: json[ApiKeys.birthDate],
    image: json[ApiKeys.image],
    bloodGroup: json[ApiKeys.bloodGroup],
    height: json[ApiKeys.height]?.toDouble(),
    weight: json[ApiKeys.weight]?.toDouble(),
    eyeColor: json[ApiKeys.eyeColor],
    hair: json[ApiKeys.hair] == null
        ? null
        : HairModel.fromJson(json[ApiKeys.hair]),
    ip: json[ApiKeys.ip],
    address: AddressModel.fromJson(json[ApiKeys.address]),
    macAddress: json[ApiKeys.macAddress],
    university: json[ApiKeys.university],
    bank: json[ApiKeys.bank] == null
        ? null
        : BankModel.fromJson(json[ApiKeys.bank]),
    company: json[ApiKeys.company] == null
        ? null
        : CompanyModel.fromJson(json[ApiKeys.company]),
    ein: json[ApiKeys.ein],
    ssn: json[ApiKeys.ssn],
    userAgent: json[ApiKeys.userAgent],
    crypto: json[ApiKeys.crypto] == null
        ? null
        : CryptoModel.fromJson(json[ApiKeys.crypto]),
    role: json[ApiKeys.role],
  );

  Map<String, dynamic> toJson() => {
    ApiKeys.id: id,
    ApiKeys.firstName: firstName,
    ApiKeys.lastName: lastName,
    ApiKeys.maidenName: maidenName,
    ApiKeys.age: age,
    ApiKeys.gender: gender,
    ApiKeys.email: email,
    ApiKeys.phone: phone,
    ApiKeys.username: username,
    ApiKeys.password: password,
    ApiKeys.birthDate: birthDate,
    ApiKeys.image: image,
    ApiKeys.bloodGroup: bloodGroup,
    ApiKeys.height: height,
    ApiKeys.weight: weight,
    ApiKeys.eyeColor: eyeColor,
    ApiKeys.hair: hair?.toJson(),
    ApiKeys.ip: ip,
    ApiKeys.address: address,
    ApiKeys.macAddress: macAddress,
    ApiKeys.university: university,
    ApiKeys.bank: bank?.toJson(),
    ApiKeys.company: company?.toJson(),
    ApiKeys.ein: ein,
    ApiKeys.ssn: ssn,
    ApiKeys.userAgent: userAgent,
    ApiKeys.crypto: crypto?.toJson(),
    ApiKeys.role: role,
  };
}
