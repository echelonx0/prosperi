// lib/features/vouchers/domain/services/wallet_service.dart
import 'package:dartz/dartz.dart';
import '../data/repositories/wallet_repository.dart';
import '../models/wallet.dart';
import '../../core/failure.dart';

class WalletService {
  final WalletRepository _repository;

  WalletService(this._repository);

  Future<Either<Failure, Wallet>> createWallet(String ownerId) {
    return _repository.createWallet(ownerId);
  }

  Future<Either<Failure, Wallet>> getWalletByOwner(String ownerId) {
    return _repository.getWalletByOwner(ownerId);
  }

  Future<Either<Failure, Wallet>> updateBalances(
      String walletId, List<CryptoBalance> balances) {
    return _repository.updateBalances(walletId, balances);
  }

  Future<Either<Failure, Wallet>> setBackupStatus(
      String walletId, bool isBackedUp) {
    return _repository.setBackupStatus(walletId, isBackedUp);
  }

  /// Get balance for a specific crypto type
  Future<Either<Failure, double>> getCryptoBalance(
      String ownerId, CryptoType type) async {
    final walletResult = await getWalletByOwner(ownerId);

    return walletResult.fold(
      (failure) => Left(failure),
      (wallet) {
        final balance = wallet.cryptoBalances
            .firstWhere(
              (b) => b.type == type,
              orElse: () => CryptoBalance(
                type: type,
                balance: 0.0,
                address: '',
              ),
            )
            .balance;

        return Right(balance);
      },
    );
  }

  /// Add a new crypto balance to a wallet
  Future<Either<Failure, Wallet>> addCryptoBalance(
    String ownerId,
    CryptoType type,
    double amount,
    String address,
  ) async {
    final walletResult = await getWalletByOwner(ownerId);

    return walletResult.fold(
      (failure) => Left(failure),
      (wallet) {
        final updatedBalances = List<CryptoBalance>.from(wallet.cryptoBalances);

        // Check if this crypto type already exists
        final existingIndex = updatedBalances.indexWhere((b) => b.type == type);

        if (existingIndex >= 0) {
          // Update existing balance
          final existing = updatedBalances[existingIndex];
          updatedBalances[existingIndex] = CryptoBalance(
            type: type,
            balance: existing.balance + amount,
            address: address,
          );
        } else {
          // Add new balance
          updatedBalances.add(CryptoBalance(
            type: type,
            balance: amount,
            address: address,
          ));
        }

        return _repository.updateBalances(wallet.id, updatedBalances);
      },
    );
  }
}
