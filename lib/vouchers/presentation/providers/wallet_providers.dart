// lib/features/vouchers/presentation/providers/wallet_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

import '../../core/failure.dart';
import '../../domain/data/datasources/wallet_api.dart';
import '../../domain/data/repositories/wallet_repository.dart';
import '../../domain/data/repositories/wallet_repository_impl.dart';
import '../../domain/models/wallet.dart';
import '../../domain/services/wallet_service_providers.dart';
import 'voucher_providers.dart';

// API provider
final walletApiProvider = Provider<WalletApi>((ref) {
  final dio = ref.watch(dioProvider);
  const baseUrl = 'https://api.example.com'; // Replace with your API URL
  return WalletApi(dio, baseUrl);
});

// Repository provider
final walletRepositoryProvider = Provider<WalletRepository>((ref) {
  final walletApi = ref.watch(walletApiProvider);
  return WalletRepositoryImpl(walletApi);
});

// Service provider
final walletServiceProvider = Provider<WalletService>((ref) {
  final repository = ref.watch(walletRepositoryProvider);
  return WalletService(repository);
});

// Current user wallet provider
final userWalletProvider =
    FutureProvider.family<Wallet, String>((ref, userId) async {
  final walletService = ref.watch(walletServiceProvider);
  final result = await walletService.getWalletByOwner(userId);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (wallet) => wallet,
  );
});

// Crypto balance providers for each type
final btcBalanceProvider =
    FutureProvider.family<double, String>((ref, userId) async {
  final walletService = ref.watch(walletServiceProvider);
  final result = await walletService.getCryptoBalance(userId, CryptoType.BTC);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (balance) => balance,
  );
});

final ethBalanceProvider =
    FutureProvider.family<double, String>((ref, userId) async {
  final walletService = ref.watch(walletServiceProvider);
  final result = await walletService.getCryptoBalance(userId, CryptoType.ETH);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (balance) => balance,
  );
});

final usdtBalanceProvider =
    FutureProvider.family<double, String>((ref, userId) async {
  final walletService = ref.watch(walletServiceProvider);
  final result = await walletService.getCryptoBalance(userId, CryptoType.USDT);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (balance) => balance,
  );
});

final usdcBalanceProvider =
    FutureProvider.family<double, String>((ref, userId) async {
  final walletService = ref.watch(walletServiceProvider);
  final result = await walletService.getCryptoBalance(userId, CryptoType.USDC);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (balance) => balance,
  );
});

// Wallet operation state
class WalletOperationState {
  final bool isLoading;
  final Failure? failure;
  final Wallet? wallet;

  WalletOperationState({
    this.isLoading = false,
    this.failure,
    this.wallet,
  });

  WalletOperationState copyWith({
    bool? isLoading,
    Failure? failure,
    Wallet? wallet,
  }) {
    return WalletOperationState(
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
      wallet: wallet ?? this.wallet,
    );
  }
}

class WalletOperationNotifier extends StateNotifier<WalletOperationState> {
  final WalletService _walletService;

  WalletOperationNotifier(this._walletService) : super(WalletOperationState());

  Future<void> createWallet(String ownerId) async {
    state = state.copyWith(isLoading: true, failure: null);

    final result = await _walletService.createWallet(ownerId);

    result.fold(
      (failure) => state = state.copyWith(isLoading: false, failure: failure),
      (wallet) => state = state.copyWith(isLoading: false, wallet: wallet),
    );
  }

  Future<void> addCryptoBalance(
      String ownerId, CryptoType type, double amount, String address) async {
    state = state.copyWith(isLoading: true, failure: null);

    final result =
        await _walletService.addCryptoBalance(ownerId, type, amount, address);

    result.fold(
      (failure) => state = state.copyWith(isLoading: false, failure: failure),
      (wallet) => state = state.copyWith(isLoading: false, wallet: wallet),
    );
  }

  Future<void> setBackupStatus(String walletId, bool isBackedUp) async {
    state = state.copyWith(isLoading: true, failure: null);

    final result = await _walletService.setBackupStatus(walletId, isBackedUp);

    result.fold(
      (failure) => state = state.copyWith(isLoading: false, failure: failure),
      (wallet) => state = state.copyWith(isLoading: false, wallet: wallet),
    );
  }
}

final walletOperationProvider =
    StateNotifierProvider<WalletOperationNotifier, WalletOperationState>((ref) {
  final walletService = ref.watch(walletServiceProvider);
  return WalletOperationNotifier(walletService);
});

// Additional extension on Wallet class to make UI operations easier
// extension WalletExtensions on Wallet {
//   CryptoBalance getBalance(CryptoType type) {
//     return cryptoBalances.firstWhere(
//       (b) => b.type == type,
//       orElse: () => CryptoBalance(
//         type: type,
//         balance: 0.0,
//         address: '',
//       ),
//     );
//   }

//   double getTotalBalanceInUsd() {
//     // This is a simplified implementation - in a real app, you'd need to get
//     // current exchange rates for each crypto type
//     return cryptoBalances.fold(0.0, (sum, balance) {
//       switch (balance.type) {
//         case CryptoType.BTC:
//           return sum + (balance.balance * 60000); // Example BTC price
//         case CryptoType.ETH:
//           return sum + (balance.balance * 3000); // Example ETH price
//         case CryptoType.USDT:
//         case CryptoType.USDC:
//           return sum + balance.balance; // Stablecoins are roughly 1:1 with USD
//       }
//     });
//   }
// }
