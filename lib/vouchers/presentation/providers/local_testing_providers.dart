// lib/features/vouchers/presentation/providers/local_testing_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/data/datasources/local_ethereum_repository.dart';
import '../../domain/data/datasources/local_testing_setup.dart';
import '../../voucher_repository.dart';
import 'voucher_providers.dart';

// Local testing configuration
final localTestingConfigProvider = Provider<Map<String, String>>((ref) {
  return {
    'rpcUrl': 'http://localhost:8545',
    'contractAddress': '0x5FbDB2315678afecb367f032d93F642f64180aa3',
    'privateKey':
        '0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80',
    'testAccount': '0x70997970C51812dc3A010C7d01b50e0d17dc79C8',
  };
});

// Local Ethereum API provider
final localEthereumApiProvider = Provider<LocalEthereumApi>((ref) {
  final config = ref.watch(localTestingConfigProvider);
  return LocalEthereumApi(
    rpcUrl: config['rpcUrl']!,
    contractAddress: config['contractAddress']!,
    privateKey: config['privateKey']!,
  );
});

// Local testing repository provider
final localTestingRepositoryProvider = Provider<VoucherRepository>((ref) {
  final api = ref.watch(localEthereumApiProvider);
  return LocalEthereumRepository(api);
});

// Override the main repository provider for testing
final isLocalTestingProvider = StateProvider<bool>((ref) => false);

final testAwareVoucherRepositoryProvider = Provider<VoucherRepository>((ref) {
  final isLocalTesting = ref.watch(isLocalTestingProvider);

  if (isLocalTesting) {
    return ref.watch(localTestingRepositoryProvider);
  } else {
    // Return your production repository
    return ref.watch(voucherRepositoryProvider);
  }
});
