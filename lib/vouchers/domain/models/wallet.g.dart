// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CryptoBalanceImpl _$$CryptoBalanceImplFromJson(Map<String, dynamic> json) =>
    _$CryptoBalanceImpl(
      type: $enumDecode(_$CryptoTypeEnumMap, json['type']),
      balance: (json['balance'] as num).toDouble(),
      address: json['address'] as String,
    );

Map<String, dynamic> _$$CryptoBalanceImplToJson(_$CryptoBalanceImpl instance) =>
    <String, dynamic>{
      'type': _$CryptoTypeEnumMap[instance.type]!,
      'balance': instance.balance,
      'address': instance.address,
    };

const _$CryptoTypeEnumMap = {
  CryptoType.BTC: 'BTC',
  CryptoType.ETH: 'ETH',
  CryptoType.USDT: 'USDT',
  CryptoType.USDC: 'USDC',
};

_$WalletImpl _$$WalletImplFromJson(Map<String, dynamic> json) => _$WalletImpl(
      id: json['id'] as String,
      ownerId: json['ownerId'] as String,
      cryptoBalances: (json['cryptoBalances'] as List<dynamic>)
          .map((e) => CryptoBalance.fromJson(e as Map<String, dynamic>))
          .toList(),
      seedPhrase: json['seedPhrase'] as String,
      isBackedUp: json['isBackedUp'] as bool,
    );

Map<String, dynamic> _$$WalletImplToJson(_$WalletImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'ownerId': instance.ownerId,
      'cryptoBalances': instance.cryptoBalances,
      'seedPhrase': instance.seedPhrase,
      'isBackedUp': instance.isBackedUp,
    };
