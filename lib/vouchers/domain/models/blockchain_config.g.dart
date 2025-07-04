// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blockchain_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BlockchainConfigImpl _$$BlockchainConfigImplFromJson(
        Map<String, dynamic> json) =>
    _$BlockchainConfigImpl(
      type: $enumDecode(_$BlockchainTypeEnumMap, json['type']),
      nodeUrl: json['nodeUrl'] as String,
      chainId: (json['chainId'] as num).toInt(),
      additionalConfig: json['additionalConfig'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$BlockchainConfigImplToJson(
        _$BlockchainConfigImpl instance) =>
    <String, dynamic>{
      'type': _$BlockchainTypeEnumMap[instance.type]!,
      'nodeUrl': instance.nodeUrl,
      'chainId': instance.chainId,
      'additionalConfig': instance.additionalConfig,
    };

const _$BlockchainTypeEnumMap = {
  BlockchainType.lisk: 'lisk',
  BlockchainType.solana: 'solana',
  BlockchainType.ethereum: 'ethereum',
};
