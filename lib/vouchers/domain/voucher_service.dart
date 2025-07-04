// lib/features/vouchers/domain/services/voucher_service.dart

import 'package:dartz/dartz.dart';
import '../core/failure.dart';
import '../voucher_repository.dart';
import 'models/redemption_params.dart';
import 'models/voucher.dart';
import 'models/voucher_creation_params.dart';
import 'models/voucher_transaction.dart';

class VoucherService {
  final VoucherRepository _repository;

  VoucherService(this._repository);

  Future<Either<Failure, Voucher>> createVoucher(VoucherCreationParams params) {
    return _repository.createVoucher(params);
  }

  Future<Either<Failure, VoucherTransaction>> purchaseVoucher(
    String voucherId,
    String buyerAddress,
  ) {
    return _repository.purchaseVoucher(voucherId, buyerAddress);
  }

  Future<Either<Failure, VoucherTransaction>> transferVoucher(
    String voucherId,
    String toAddress,
  ) {
    return _repository.transferVoucher(voucherId, toAddress);
  }

  Future<Either<Failure, VoucherTransaction>> redeemVoucher(
    RedemptionParams params,
  ) {
    return _repository.redeemVoucher(params);
  }

  Future<Either<Failure, Voucher>> getVoucher(String voucherId) {
    return _repository.getVoucher(voucherId);
  }

  Future<Either<Failure, List<Voucher>>> getVouchersByOwner(
    String ownerAddress,
  ) {
    return _repository.getVouchersByOwner(ownerAddress);
  }

  Future<Either<Failure, List<VoucherTransaction>>> getVoucherTransactions(
    String voucherId,
  ) {
    return _repository.getVoucherTransactions(voucherId);
  }

  Future<Either<Failure, String>> generateVoucherQrCode(String voucherId) {
    return _repository.generateVoucherQrCode(voucherId);
  }

  Future<Either<Failure, bool>> validateVoucher(String voucherId) {
    return _repository.validateVoucher(voucherId);
  }
}
