// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VoucherTransactionImpl _$$VoucherTransactionImplFromJson(
        Map<String, dynamic> json) =>
    _$VoucherTransactionImpl(
      id: json['id'] as String,
      voucherId: json['voucherId'] as String,
      fromAddress: json['fromAddress'] as String,
      toAddress: json['toAddress'] as String,
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      amount: (json['amount'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      blockchainTxId: json['blockchainTxId'] as String,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$$VoucherTransactionImplToJson(
        _$VoucherTransactionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'voucherId': instance.voucherId,
      'fromAddress': instance.fromAddress,
      'toAddress': instance.toAddress,
      'type': _$TransactionTypeEnumMap[instance.type]!,
      'amount': instance.amount,
      'timestamp': instance.timestamp.toIso8601String(),
      'blockchainTxId': instance.blockchainTxId,
      'note': instance.note,
    };

const _$TransactionTypeEnumMap = {
  TransactionType.creation: 'creation',
  TransactionType.purchase: 'purchase',
  TransactionType.transfer: 'transfer',
  TransactionType.redemption: 'redemption',
};
