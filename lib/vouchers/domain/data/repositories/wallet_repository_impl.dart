// lib/features/vouchers/data/repositories/wallet_repository_impl.dart

import '../../../core/failure.dart';
import '../../models/wallet.dart';
import '../datasources/wallet_api.dart';
import 'package:dartz/dartz.dart';

import 'wallet_repository.dart';

class WalletRepositoryImpl implements WalletRepository {
  final WalletApi _walletApi;

  WalletRepositoryImpl(this._walletApi);

  @override
  Future<Either<Failure, Wallet>> createWallet(String ownerId) async {
    try {
      final wallet = await _walletApi.createWallet(ownerId);
      return Right(wallet);
    } catch (e) {
      return Left(WalletFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Wallet>> getWalletByOwner(String ownerId) async {
    try {
      final wallet = await _walletApi.getWalletByOwner(ownerId);
      return Right(wallet);
    } catch (e) {
      return Left(WalletFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Wallet>> updateBalances(
      String walletId, List<CryptoBalance> balances) async {
    try {
      final wallet = await _walletApi.updateBalances(walletId, balances);
      return Right(wallet);
    } catch (e) {
      return Left(WalletFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Wallet>> setBackupStatus(
      String walletId, bool isBackedUp) async {
    try {
      final wallet = await _walletApi.setBackupStatus(walletId, isBackedUp);
      return Right(wallet);
    } catch (e) {
      return Left(WalletFailure(e.toString()));
    }
  }
}

// lib/features/vouchers/data/repositories/wallet_repository_impl.dart

// Add this class at the top of the file
class WalletFailure extends Failure {
  WalletFailure(String message) : super(message);
}
