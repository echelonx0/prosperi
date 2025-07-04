// lib/features/vouchers/domain/repositories/voucher_repository.dart

import 'package:dartz/dartz.dart';

import 'core/failure.dart';
import 'domain/models/redemption_params.dart';
import 'domain/models/voucher.dart';
import 'domain/models/voucher_creation_params.dart';
import 'domain/models/voucher_transaction.dart';

abstract class VoucherRepository {
  /// Creates a new voucher on the blockchain
  Future<Either<Failure, Voucher>> createVoucher(VoucherCreationParams params);

  /// Purchases a voucher by transferring crypto to the issuer
  Future<Either<Failure, VoucherTransaction>> purchaseVoucher(
      String voucherId, String buyerAddress);

  /// Transfers a voucher to another user
  Future<Either<Failure, VoucherTransaction>> transferVoucher(
      String voucherId, String toAddress);

  /// Redeems a voucher (fully or partially)
  Future<Either<Failure, VoucherTransaction>> redeemVoucher(
      RedemptionParams params);

  /// Gets a voucher by ID
  Future<Either<Failure, Voucher>> getVoucher(String voucherId);

  /// Gets all vouchers owned by a user
  Future<Either<Failure, List<Voucher>>> getVouchersByOwner(
      String ownerAddress);

  /// Gets all transactions for a voucher
  Future<Either<Failure, List<VoucherTransaction>>> getVoucherTransactions(
      String voucherId);

  /// Generates a QR code for a voucher
  Future<Either<Failure, String>> generateVoucherQrCode(String voucherId);

  /// Validates a voucher (checks if it's valid for redemption)
  Future<Either<Failure, bool>> validateVoucher(String voucherId);
}
