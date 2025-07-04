// lib/features/vouchers/domain/models/wallet.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'wallet.freezed.dart';
part 'wallet.g.dart';

enum CryptoType {
  BTC,
  ETH,
  USDT,
  USDC,
}

@freezed
class CryptoBalance with _$CryptoBalance {
  const factory CryptoBalance({
    required CryptoType type,
    required double balance,
    required String address,
  }) = _CryptoBalance;

  factory CryptoBalance.fromJson(Map<String, dynamic> json) =>
      _$CryptoBalanceFromJson(json);
}

@freezed
class Wallet with _$Wallet {
  const factory Wallet({
    required String id,
    required String ownerId,
    required List<CryptoBalance> cryptoBalances,
    required String seedPhrase,
    required bool isBackedUp,
  }) = _Wallet;

  factory Wallet.fromJson(Map<String, dynamic> json) => _$WalletFromJson(json);
}

// Extension for wallet utility methods
extension WalletExtensions on Wallet {
  CryptoBalance getBalance(CryptoType type) {
    return cryptoBalances.firstWhere(
      (b) => b.type == type,
      orElse: () => CryptoBalance(
        type: type,
        balance: 0.0,
        address: '',
      ),
    );
  }

  double getTotalBalanceInUsd() {
    return cryptoBalances.fold(0.0, (sum, balance) {
      switch (balance.type) {
        case CryptoType.BTC:
          return sum + (balance.balance * 60000);
        case CryptoType.ETH:
          return sum + (balance.balance * 3000);
        case CryptoType.USDT:
        case CryptoType.USDC:
          return sum + balance.balance;
      }
    });
  }
}
