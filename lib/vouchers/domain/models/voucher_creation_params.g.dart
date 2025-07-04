// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_creation_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VoucherCreationParamsImpl _$$VoucherCreationParamsImplFromJson(
        Map<String, dynamic> json) =>
    _$VoucherCreationParamsImpl(
      value: (json['value'] as num).toDouble(),
      expiryDate: DateTime.parse(json['expiryDate'] as String),
      issuerAddress: json['issuerAddress'] as String,
      merchantName: json['merchantName'] as String?,
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$$VoucherCreationParamsImplToJson(
        _$VoucherCreationParamsImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'expiryDate': instance.expiryDate.toIso8601String(),
      'issuerAddress': instance.issuerAddress,
      'merchantName': instance.merchantName,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
    };
