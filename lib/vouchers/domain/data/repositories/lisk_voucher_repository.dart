import '../../../core/failure.dart';
import '../../../voucher_repository.dart';
import '../../models/redemption_params.dart';
import '../../models/voucher.dart';
import '../../models/voucher_creation_params.dart';
import '../../models/voucher_transaction.dart';
import '../datasources/lisk_api.dart';

import 'package:dartz/dartz.dart';

class LiskVoucherRepository implements VoucherRepository {
  final LiskApi _liskApi;

  LiskVoucherRepository(this._liskApi);

  @override
  Future<Either<Failure, Voucher>> createVoucher(
      VoucherCreationParams params) async {
    try {
      final voucher = await _liskApi.createVoucher(params);
      return Right(voucher);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, VoucherTransaction>> purchaseVoucher(
      String voucherId, String buyerAddress) async {
    try {
      final transaction =
          await _liskApi.purchaseVoucher(voucherId, buyerAddress);
      return Right(transaction);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, VoucherTransaction>> transferVoucher(
      String voucherId, String toAddress) async {
    try {
      final transaction = await _liskApi.transferVoucher(voucherId, toAddress);
      return Right(transaction);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, VoucherTransaction>> redeemVoucher(
      RedemptionParams params) async {
    try {
      final transaction = await _liskApi.redeemVoucher(params);
      return Right(transaction);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Voucher>> getVoucher(String voucherId) async {
    try {
      final voucher = await _liskApi.getVoucher(voucherId);
      return Right(voucher);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Voucher>>> getVouchersByOwner(
      String ownerAddress) async {
    try {
      final vouchers = await _liskApi.getVouchersByOwner(ownerAddress);
      return Right(vouchers);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<VoucherTransaction>>> getVoucherTransactions(
      String voucherId) async {
    try {
      final transactions = await _liskApi.getVoucherTransactions(voucherId);
      return Right(transactions);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> generateVoucherQrCode(
      String voucherId) async {
    try {
      final qrData = await _liskApi.generateVoucherQrCode(voucherId);
      return Right(qrData);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> validateVoucher(String voucherId) async {
    try {
      final isValid = await _liskApi.validateVoucher(voucherId);
      return Right(isValid);
    } catch (e) {
      return Left(BlockchainFailure(e.toString()));
    }
  }
}
