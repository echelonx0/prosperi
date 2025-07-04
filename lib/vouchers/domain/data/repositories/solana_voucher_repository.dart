// lib/features/vouchers/data/repositories/solana_voucher_repository.dart
import 'package:dartz/dartz.dart';

import '../../../core/failure.dart';
import '../../../voucher_repository.dart';
import '../../models/redemption_params.dart';
import '../../models/voucher.dart';
import '../../models/voucher_creation_params.dart';
import '../../models/voucher_transaction.dart';
import '../datasources/solana_api.dart';

class SolanaVoucherRepository implements VoucherRepository {
  final SolanaApi _solanaApi;

  SolanaVoucherRepository(this._solanaApi);

  @override
  Future<Either<Failure, Voucher>> createVoucher(
    VoucherCreationParams params,
  ) async {
    try {
      final voucher = await _solanaApi.createVoucher(params);
      return Right(voucher);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Voucher>> getVoucher(String voucherId) async {
    try {
      final voucher = await _solanaApi.getVoucher(voucherId);
      return Right(voucher);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Voucher>>> getVouchersByOwner(
    String ownerAddress,
  ) async {
    try {
      final vouchers = await _solanaApi.getVouchersByOwner(ownerAddress);
      return Right(vouchers);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<VoucherTransaction>>> getVoucherTransactions(
    String voucherId,
  ) async {
    try {
      // This will need to be implemented in SolanaApi
      // For now, return empty list to unblock development
      return Right([]);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> generateVoucherQrCode(
    String voucherId,
  ) async {
    try {
      final qrCode = await _solanaApi.generateVoucherQrCode(voucherId);
      return Right(qrCode);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, VoucherTransaction>> purchaseVoucher(
    String voucherId,
    String buyerAddress,
  ) async {
    try {
      final transaction = await _solanaApi.purchaseVoucher(
        voucherId,
        buyerAddress,
      );
      return Right(transaction);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, VoucherTransaction>> transferVoucher(
    String voucherId,
    String toAddress,
  ) async {
    try {
      final transaction = await _solanaApi.transferVoucher(
        voucherId,
        toAddress,
      );
      return Right(transaction);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> validateVoucher(String voucherId) async {
    try {
      final isValid = await _solanaApi.validateVoucher(voucherId);
      return Right(isValid);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, VoucherTransaction>> redeemVoucher(
    RedemptionParams params,
  ) {
    // TODO: implement redeemVoucher
    throw UnimplementedError();
  }

  // Add any other missing methods from VoucherRepository interface
  // Check your abstract VoucherRepository class for the complete list
}
