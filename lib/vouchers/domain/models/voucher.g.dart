// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VoucherImpl _$$VoucherImplFromJson(Map<String, dynamic> json) =>
    _$VoucherImpl(
      id: json['id'] as String,
      issuerAddress: json['issuerAddress'] as String,
      ownerAddress: json['ownerAddress'] as String,
      value: (json['value'] as num).toDouble(),
      remainingValue: (json['remainingValue'] as num).toDouble(),
      expiryDate: DateTime.parse(json['expiryDate'] as String),
      status: $enumDecode(_$VoucherStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      merchantName: json['merchantName'] as String?,
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$$VoucherImplToJson(_$VoucherImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'issuerAddress': instance.issuerAddress,
      'ownerAddress': instance.ownerAddress,
      'value': instance.value,
      'remainingValue': instance.remainingValue,
      'expiryDate': instance.expiryDate.toIso8601String(),
      'status': _$VoucherStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'merchantName': instance.merchantName,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
    };

const _$VoucherStatusEnumMap = {
  VoucherStatus.created: 'created',
  VoucherStatus.purchased: 'purchased',
  VoucherStatus.transferred: 'transferred',
  VoucherStatus.partiallyRedeemed: 'partiallyRedeemed',
  VoucherStatus.fullyRedeemed: 'fullyRedeemed',
  VoucherStatus.expired: 'expired',
};
