// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'redemption_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RedemptionParamsImpl _$$RedemptionParamsImplFromJson(
        Map<String, dynamic> json) =>
    _$RedemptionParamsImpl(
      voucherId: json['voucherId'] as String,
      merchantAddress: json['merchantAddress'] as String,
      amount: (json['amount'] as num).toDouble(),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$$RedemptionParamsImplToJson(
        _$RedemptionParamsImpl instance) =>
    <String, dynamic>{
      'voucherId': instance.voucherId,
      'merchantAddress': instance.merchantAddress,
      'amount': instance.amount,
      'note': instance.note,
    };
