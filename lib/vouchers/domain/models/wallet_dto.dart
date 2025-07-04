// lib/features/vouchers/data/dto/wallet_dto.dart
import 'wallet.dart';

class CryptoBalanceDTO {
  final String type;
  final double balance;
  final String address;

  CryptoBalanceDTO({
    required this.type,
    required this.balance,
    required this.address,
  });

  factory CryptoBalanceDTO.fromJson(Map<String, dynamic> json) {
    return CryptoBalanceDTO(
      type: json['type'],
      balance: json['balance'].toDouble(),
      address: json['address'],
    );
  }

  CryptoBalance toDomain() {
    return CryptoBalance(
      type: _mapCryptoTypeToDomain(type),
      balance: balance,
      address: address,
    );
  }

  CryptoType _mapCryptoTypeToDomain(String type) {
    switch (type) {
      case 'BTC':
        return CryptoType.BTC;
      case 'ETH':
        return CryptoType.ETH;
      case 'USDT':
        return CryptoType.USDT;
      case 'USDC':
        return CryptoType.USDC;
      default:
        throw Exception('Unknown crypto type: $type');
    }
  }
}

class WalletDTO {
  final String id;
  final String ownerId;
  final List<Map<String, dynamic>> cryptoBalances;
  final String seedPhrase;
  final bool isBackedUp;

  WalletDTO({
    required this.id,
    required this.ownerId,
    required this.cryptoBalances,
    required this.seedPhrase,
    required this.isBackedUp,
  });

  factory WalletDTO.fromJson(Map<String, dynamic> json) {
    return WalletDTO(
      id: json['id'],
      ownerId: json['ownerId'],
      cryptoBalances: (json['cryptoBalances'] as List)
          .map((item) => item as Map<String, dynamic>)
          .toList(),
      seedPhrase: json['seedPhrase'],
      isBackedUp: json['isBackedUp'],
    );
  }

  Wallet toDomain() {
    List<CryptoBalance> balances = cryptoBalances
        .map((item) => CryptoBalanceDTO.fromJson(item).toDomain())
        .toList();

    return Wallet(
      id: id,
      ownerId: ownerId,
      cryptoBalances: balances,
      seedPhrase: seedPhrase,
      isBackedUp: isBackedUp,
    );
  }
}
