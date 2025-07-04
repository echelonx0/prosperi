// lib/features/vouchers/voucher_feature.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'domain/models/blockchain_config.dart';

import 'presentation/providers/voucher_providers.dart';
import 'presentation/screens/voucher_screen.dart';
import 'presentation/screens/wallet_screen.dart';

/// Entry point for the Voucher feature
class VoucherFeature {
  /// Initialize the voucher feature with the current blockchain configuration
  static void initialize(
      ProviderContainer container, BlockchainType blockchainType) {
    // Create the appropriate blockchain config
    BlockchainConfig config;

    switch (blockchainType) {
      case BlockchainType.lisk:
        config = BlockchainConfig(
          type: BlockchainType.lisk,
          nodeUrl: 'https://api.lisk.network',
          chainId: 1,
        );
        break;
      case BlockchainType.solana:
        config = BlockchainConfig(
          type: BlockchainType.solana,
          nodeUrl: 'https://api.solana.com',
          chainId: 1,
        );
        break;
      default:
        config = BlockchainConfig(
          type: BlockchainType.lisk,
          nodeUrl: 'https://api.lisk.network',
          chainId: 1,
        );
    }

    // Set the blockchain config in the provider
    container.read(blockchainConfigProvider.notifier).state = config;
  }

  /// Switch to a different blockchain
  static void switchBlockchain(
      ProviderContainer container, BlockchainType type) {
    container.read(blockchainSwitcherProvider)(type);
  }

  /// Get the Vouchers screen widget
  static Widget getVouchersScreen(String userAddress) {
    return VouchersScreen(userAddress: userAddress);
  }

  /// Get the Wallet screen widget
  static Widget getWalletScreen(String userId) {
    return WalletScreen(userId: userId);
  }
}
