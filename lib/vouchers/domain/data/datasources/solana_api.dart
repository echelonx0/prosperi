// lib/features/vouchers/data/datasources/solana_api.dart
import 'package:dio/dio.dart';
import 'dart:convert';

import '../../models/blockchain_config.dart';
import '../../models/redemption_params.dart';
import '../../models/voucher.dart';
import '../../models/voucher_creation_params.dart';
import '../../models/voucher_transaction.dart';
import '../dto/solana_dto.dart';

class SolanaApi {
  final Dio _dio;
  final BlockchainConfig _config;

  SolanaApi(this._dio, this._config) {
    _dio.options.baseUrl = _config.nodeUrl;
    _dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }

  Future<Voucher> createVoucher(VoucherCreationParams params) async {
    try {
      final response = await _dio.post('/solana/vouchers/create', data: {
        'value': params.value,
        'expiryDate': params.expiryDate.toIso8601String(),
        'issuerAddress': params.issuerAddress,
        'merchantName': params.merchantName,
        'description': params.description,
        'imageUrl': params.imageUrl,
      });

      return SolanaVoucherDTO.fromJson(response.data).toDomain();
    } catch (e) {
      throw Exception('Failed to create voucher: ${e.toString()}');
    }
  }

  Future<Voucher> getVoucher(String voucherId) async {
    try {
      final response = await _dio.get('/solana/vouchers/$voucherId');
      return SolanaVoucherDTO.fromJson(response.data).toDomain();
    } catch (e) {
      throw Exception('Failed to get voucher: ${e.toString()}');
    }
  }

  Future<List<Voucher>> getVouchersByOwner(String ownerAddress) async {
    try {
      final response = await _dio.get('/solana/vouchers/owner/$ownerAddress');
      final List<dynamic> voucherData = response.data['vouchers'];

      return voucherData
          .map((json) => SolanaVoucherDTO.fromJson(json).toDomain())
          .toList();
    } catch (e) {
      throw Exception('Failed to get vouchers by owner: ${e.toString()}');
    }
  }

  Future<String> generateVoucherQrCode(String voucherId) async {
    try {
      // Generate QR code data for Solana voucher
      final qrData = {
        'voucherId': voucherId,
        'blockchain': 'solana',
        'network': _config.type,
        'type': 'voucher_redemption',
        'timestamp': DateTime.now().toIso8601String(),
      };

      return jsonEncode(qrData);
    } catch (e) {
      throw Exception('Failed to generate QR code: ${e.toString()}');
    }
  }

  Future<VoucherTransaction> purchaseVoucher(
      String voucherId, String buyerAddress) async {
    try {
      final response =
          await _dio.post('/solana/vouchers/$voucherId/purchase', data: {
        'buyerAddress': buyerAddress,
      });

      return VoucherTransaction(
        id: response.data['transactionId'],
        voucherId: voucherId,
        fromAddress: buyerAddress,
        toAddress: response.data['sellerAddress'],
        type: TransactionType.purchase,
        amount: response.data['amount'].toDouble(),
        timestamp: DateTime.parse(response.data['timestamp']),
        blockchainTxId: response.data['blockchainTxId'],
        note: 'Voucher purchase',
      );
    } catch (e) {
      throw Exception('Failed to purchase voucher: ${e.toString()}');
    }
  }

  Future<VoucherTransaction> transferVoucher(
      String voucherId, String toAddress) async {
    try {
      final response =
          await _dio.post('/solana/vouchers/$voucherId/transfer', data: {
        'toAddress': toAddress,
      });

      return VoucherTransaction(
        id: response.data['transactionId'],
        voucherId: voucherId,
        fromAddress: response.data['fromAddress'],
        toAddress: toAddress,
        type: TransactionType.transfer,
        amount: 0.0, // Transfer doesn't change value
        timestamp: DateTime.parse(response.data['timestamp']),
        blockchainTxId: response.data['blockchainTxId'],
        note: 'Voucher transfer',
      );
    } catch (e) {
      throw Exception('Failed to transfer voucher: ${e.toString()}');
    }
  }

  Future<VoucherTransaction> redeemVoucher(RedemptionParams params) async {
    try {
      final response =
          await _dio.post('/solana/vouchers/${params.voucherId}/redeem', data: {
        'merchantAddress': params.merchantAddress,
        'amount': params.amount,
        'note': params.note,
      });

      return VoucherTransaction(
        id: response.data['transactionId'],
        voucherId: params.voucherId,
        fromAddress: params.merchantAddress,
        toAddress: response.data['ownerAddress'],
        type: TransactionType.redemption,
        amount: params.amount,
        timestamp: DateTime.parse(response.data['timestamp']),
        blockchainTxId: response.data['blockchainTxId'],
        note: params.note,
      );
    } catch (e) {
      throw Exception('Failed to redeem voucher: ${e.toString()}');
    }
  }

  Future<bool> validateVoucher(String voucherId) async {
    try {
      final response = await _dio.get('/solana/vouchers/$voucherId/validate');
      return response.data['isValid'] ?? false;
    } catch (e) {
      throw Exception('Failed to validate voucher: ${e.toString()}');
    }
  }

  // Optional: Get transaction history for a voucher
  Future<List<VoucherTransaction>> getVoucherTransactions(
      String voucherId) async {
    try {
      final response =
          await _dio.get('/solana/vouchers/$voucherId/transactions');
      final List<dynamic> transactionData = response.data['transactions'];

      return transactionData
          .map((json) => VoucherTransaction(
                id: json['id'],
                voucherId: voucherId,
                fromAddress: json['fromAddress'],
                toAddress: json['toAddress'],
                type: TransactionType.values.firstWhere(
                  (t) => t.toString().split('.').last == json['type'],
                  orElse: () => TransactionType.transfer,
                ),
                amount: json['amount'].toDouble(),
                timestamp: DateTime.parse(json['timestamp']),
                blockchainTxId: json['blockchainTxId'],
                note: json['note'],
              ))
          .toList();
    } catch (e) {
      throw Exception('Failed to get voucher transactions: ${e.toString()}');
    }
  }
}
