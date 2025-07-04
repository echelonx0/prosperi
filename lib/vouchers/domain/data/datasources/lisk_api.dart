// lib/features/vouchers/data/datasources/lisk_api.dart
import 'package:dio/dio.dart';

import '../../models/blockchain_config.dart';
import '../../models/redemption_params.dart';
import '../../models/voucher.dart';
import '../../models/voucher_creation_params.dart';
import '../../models/voucher_transaction.dart';
import '../dto/lisk_dto.dart';

class LiskApi {
  final Dio _dio;
  final BlockchainConfig _config;

  LiskApi(this._dio, this._config) {
    _dio.options.baseUrl = _config.nodeUrl;
    // Setup any other Dio configurations needed for Lisk
  }

  Future<Voucher> createVoucher(VoucherCreationParams params) async {
    try {
      final response = await _dio.post('/api/vouchers/create', data: {
        'value': params.value,
        'expiryDate': params.expiryDate.toIso8601String(),
        'issuerAddress': params.issuerAddress,
        'merchantName': params.merchantName,
        'description': params.description,
        'imageUrl': params.imageUrl,
      });

      return LiskVoucherDTO.fromJson(response.data).toDomain();
    } catch (e) {
      throw Exception('Failed to create voucher: ${e.toString()}');
    }
  }

  Future<VoucherTransaction> purchaseVoucher(
      String voucherId, String buyerAddress) async {
    try {
      final response = await _dio.post('/api/vouchers/purchase', data: {
        'voucherId': voucherId,
        'buyerAddress': buyerAddress,
      });

      return LiskTransactionDTO.fromJson(response.data).toDomain();
    } catch (e) {
      throw Exception('Failed to purchase voucher: ${e.toString()}');
    }
  }

  Future<VoucherTransaction> transferVoucher(
      String voucherId, String toAddress) async {
    try {
      final response = await _dio.post('/api/vouchers/transfer', data: {
        'voucherId': voucherId,
        'toAddress': toAddress,
      });

      return LiskTransactionDTO.fromJson(response.data).toDomain();
    } catch (e) {
      throw Exception('Failed to transfer voucher: ${e.toString()}');
    }
  }

  Future<VoucherTransaction> redeemVoucher(RedemptionParams params) async {
    try {
      final response = await _dio.post('/api/vouchers/redeem', data: {
        'voucherId': params.voucherId,
        'merchantAddress': params.merchantAddress,
        'amount': params.amount,
        'note': params.note,
      });

      return LiskTransactionDTO.fromJson(response.data).toDomain();
    } catch (e) {
      throw Exception('Failed to redeem voucher: ${e.toString()}');
    }
  }

  Future<Voucher> getVoucher(String voucherId) async {
    try {
      final response = await _dio.get('/api/vouchers/$voucherId');
      return LiskVoucherDTO.fromJson(response.data).toDomain();
    } catch (e) {
      throw Exception('Failed to get voucher: ${e.toString()}');
    }
  }

  Future<List<Voucher>> getVouchersByOwner(String ownerAddress) async {
    try {
      final response = await _dio.get('/api/vouchers/owner/$ownerAddress');
      final List<dynamic> vouchersData = response.data;

      return vouchersData
          .map((data) => LiskVoucherDTO.fromJson(data).toDomain())
          .toList();
    } catch (e) {
      throw Exception('Failed to get vouchers by owner: ${e.toString()}');
    }
  }

  Future<List<VoucherTransaction>> getVoucherTransactions(
      String voucherId) async {
    try {
      final response = await _dio.get('/api/vouchers/$voucherId/transactions');
      final List<dynamic> transactionsData = response.data;

      return transactionsData
          .map((data) => LiskTransactionDTO.fromJson(data).toDomain())
          .toList();
    } catch (e) {
      throw Exception('Failed to get voucher transactions: ${e.toString()}');
    }
  }

  Future<String> generateVoucherQrCode(String voucherId) async {
    try {
      final response = await _dio.get('/api/vouchers/$voucherId/qrcode');
      return response.data['qrCodeData'];
    } catch (e) {
      throw Exception('Failed to generate QR code: ${e.toString()}');
    }
  }

  Future<bool> validateVoucher(String voucherId) async {
    try {
      final response = await _dio.get('/api/vouchers/$voucherId/validate');
      return response.data['isValid'];
    } catch (e) {
      throw Exception('Failed to validate voucher: ${e.toString()}');
    }
  }
}
