// lib/features/vouchers/domain/models/blockchain_config.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'blockchain_config.freezed.dart';
part 'blockchain_config.g.dart';

enum BlockchainType { lisk, solana, ethereum }

@freezed
class BlockchainConfig with _$BlockchainConfig {
  const factory BlockchainConfig({
    required BlockchainType type,
    required String nodeUrl,
    required int chainId,
    Map<String, dynamic>? additionalConfig,
  }) = _BlockchainConfig;

  factory BlockchainConfig.fromJson(Map<String, dynamic> json) =>
      _$BlockchainConfigFromJson(json);
}
