// lib/features/vouchers/data/datasources/wallet_api.dart

import '../../models/wallet.dart';
import 'package:dio/dio.dart';

import '../../models/wallet_dto.dart';

class WalletApi {
  final Dio _dio;
  final String _baseUrl;

  WalletApi(this._dio, this._baseUrl) {
    _dio.options.baseUrl = _baseUrl;
  }

  Future<Wallet> createWallet(String ownerId) async {
    try {
      // Generate new wallet with private/public keys
      final response = await _dio.post('/api/wallets', data: {
        'ownerId': ownerId,
      });

      return WalletDTO.fromJson(response.data).toDomain();
    } catch (e) {
      throw Exception('Failed to create wallet: ${e.toString()}');
    }
  }

  Future<Wallet> getWalletByOwner(String ownerId) async {
    try {
      final response = await _dio.get('/api/wallets/owner/$ownerId');
      return WalletDTO.fromJson(response.data).toDomain();
    } catch (e) {
      throw Exception('Failed to get wallet: ${e.toString()}');
    }
  }

  Future<Wallet> updateBalances(
      String walletId, List<CryptoBalance> balances) async {
    try {
      final List<Map<String, dynamic>> balancesData = balances
          .map((b) => {
                'type': b.type.toString(),
                'balance': b.balance,
                'address': b.address,
              })
          .toList();

      final response = await _dio.put('/api/wallets/$walletId/balances', data: {
        'balances': balancesData,
      });

      return WalletDTO.fromJson(response.data).toDomain();
    } catch (e) {
      throw Exception('Failed to update balances: ${e.toString()}');
    }
  }

  Future<Wallet> setBackupStatus(String walletId, bool isBackedUp) async {
    try {
      final response = await _dio.put('/api/wallets/$walletId/backup', data: {
        'isBackedUp': isBackedUp,
      });

      return WalletDTO.fromJson(response.data).toDomain();
    } catch (e) {
      throw Exception('Failed to set backup status: ${e.toString()}');
    }
  }
}
