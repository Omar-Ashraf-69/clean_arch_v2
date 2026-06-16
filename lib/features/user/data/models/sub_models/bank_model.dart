
import 'package:clean_arch_v2/core/database/api/end_points.dart';

class BankModel {
  final String? cardExpire;
  final String? cardNumber;
  final String? cardType;
  final String? currency;
  final String? iban;

  BankModel({
    this.cardExpire,
    this.cardNumber,
    this.cardType,
    this.currency,
    this.iban,
  });
  factory BankModel.fromJson(Map<String, dynamic> json) => BankModel(
    cardExpire: json[ApiKeys.cardExpire],
    cardNumber: json[ApiKeys.cardNumber],
    cardType: json[ApiKeys.cardType],
    currency: json[ApiKeys.currency],
    iban: json[ApiKeys.iban],
  );

  Map<String, dynamic> toJson() => {
    ApiKeys.cardExpire: cardExpire,
    ApiKeys.cardNumber: cardNumber,
    ApiKeys.cardType: cardType,
    ApiKeys.currency: currency,
    ApiKeys.iban: iban,
  };
}
