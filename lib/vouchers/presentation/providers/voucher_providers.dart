// lib/features/vouchers/presentation/providers/voucher_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

import '../../domain/data/datasources/lisk_api.dart';
import '../../domain/data/datasources/solana_api.dart';
import '../../domain/data/repositories/lisk_voucher_repository.dart';
import '../../domain/data/repositories/solana_voucher_repository.dart';
import '../../domain/models/blockchain_config.dart';
import '../../domain/models/voucher.dart';
import '../../domain/models/voucher_transaction.dart';
import '../../domain/voucher_service.dart';
import '../../voucher_repository.dart';

// Configuration provider
final blockchainConfigProvider = StateProvider<BlockchainConfig>((ref) {
  // Default to Lisk initially
  return BlockchainConfig(
    type: BlockchainType.lisk,
    nodeUrl: 'https://api.lisk.network',
    chainId: 1,
  );
});

// Dio provider for HTTP client
final dioProvider = Provider<Dio>((ref) {
  return Dio()..interceptors.add(LogInterceptor(responseBody: true));
});

// API providers
final liskApiProvider = Provider<LiskApi>((ref) {
  final dio = ref.watch(dioProvider);
  final config = ref.watch(blockchainConfigProvider);
  return LiskApi(dio, config);
});

final solanaApiProvider = Provider<SolanaApi>((ref) {
  final dio = ref.watch(dioProvider);
  final config = ref.watch(blockchainConfigProvider);
  return SolanaApi(dio, config);
});

// Repository provider - dynamically selects implementation based on config
final voucherRepositoryProvider = Provider<VoucherRepository>((ref) {
  final config = ref.watch(blockchainConfigProvider);

  switch (config.type) {
    case BlockchainType.lisk:
      final liskApi = ref.watch(liskApiProvider);
      return LiskVoucherRepository(liskApi);

    case BlockchainType.solana:
      final solanaApi = ref.watch(solanaApiProvider);
      return SolanaVoucherRepository(solanaApi);

    default:
      final liskApi = ref.watch(liskApiProvider);
      return LiskVoucherRepository(liskApi);
  }
});

// Service provider
final voucherServiceProvider = Provider<VoucherService>((ref) {
  final repository = ref.watch(voucherRepositoryProvider);
  return VoucherService(repository);
});

// Voucher list provider for a specific owner
final ownerVouchersProvider =
    FutureProvider.family<List<Voucher>, String>((ref, ownerAddress) async {
  final voucherService = ref.watch(voucherServiceProvider);
  final result = await voucherService.getVouchersByOwner(ownerAddress);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (vouchers) => vouchers,
  );
});

// Single voucher provider by ID
final voucherProvider =
    FutureProvider.family<Voucher, String>((ref, voucherId) async {
  final voucherService = ref.watch(voucherServiceProvider);
  final result = await voucherService.getVoucher(voucherId);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (voucher) => voucher,
  );
});

// Voucher transactions provider
final voucherTransactionsProvider =
    FutureProvider.family<List<VoucherTransaction>, String>(
        (ref, voucherId) async {
  final voucherService = ref.watch(voucherServiceProvider);
  final result = await voucherService.getVoucherTransactions(voucherId);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (transactions) => transactions,
  );
});

// QR code provider
final voucherQrCodeProvider =
    FutureProvider.family<String, String>((ref, voucherId) async {
  final voucherService = ref.watch(voucherServiceProvider);
  final result = await voucherService.generateVoucherQrCode(voucherId);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (qrCode) => qrCode,
  );
});

// Blockchain switcher provider - for changing between blockchains
final blockchainSwitcherProvider =
    Provider<void Function(BlockchainType)>((ref) {
  return (BlockchainType type) {
    final currentConfig = ref.read(blockchainConfigProvider);

    BlockchainConfig newConfig;
    switch (type) {
      case BlockchainType.lisk:
        newConfig = BlockchainConfig(
          type: BlockchainType.lisk,
          nodeUrl: 'https://api.lisk.network',
          chainId: 1,
        );
        break;
      case BlockchainType.solana:
        newConfig = BlockchainConfig(
          type: BlockchainType.solana,
          nodeUrl: 'https://api.solana.com',
          chainId: 1,
        );
        break;
      default:
        newConfig = currentConfig;
    }

    ref.read(blockchainConfigProvider.notifier).state = newConfig;
  };
});
