// Providers for secure storage and blockchain helper
// lib/features/vouchers/presentation/providers/blockchain_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/data/utils/blockchain_helper.dart';
import '../../domain/data/utils/blockchain_helpers.dart';
import 'voucher_providers.dart'; // For dioProvider

final secureStorageProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService();
});

final blockchainHelperProvider = Provider<BlockchainHelper>((ref) {
  final dio = ref.watch(dioProvider);
  final secureStorage = ref.watch(secureStorageProvider);
  return BlockchainHelper(dio, secureStorage);
});
