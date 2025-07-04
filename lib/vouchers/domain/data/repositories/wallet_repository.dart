// lib/features/vouchers/domain/repositories/wallet_repository.dart

import '../../../core/failure.dart';
import '../../models/wallet.dart';
import 'package:dartz/dartz.dart';

abstract class WalletRepository {
  /// Create a new wallet
  Future<Either<Failure, Wallet>> createWallet(String ownerId);

  /// Get a wallet by owner ID
  Future<Either<Failure, Wallet>> getWalletByOwner(String ownerId);

  /// Update crypto balances in wallet
  Future<Either<Failure, Wallet>> updateBalances(
      String walletId, List<CryptoBalance> balances);

  /// Mark wallet as backed up
  Future<Either<Failure, Wallet>> setBackupStatus(
      String walletId, bool isBackedUp);
}
