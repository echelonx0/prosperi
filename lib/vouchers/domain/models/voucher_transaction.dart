// lib/features/vouchers/domain/models/voucher_transaction.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'voucher_transaction.freezed.dart';
part 'voucher_transaction.g.dart';

enum TransactionType { creation, purchase, transfer, redemption }

@freezed
class VoucherTransaction with _$VoucherTransaction {
  const factory VoucherTransaction({
    required String id,
    required String voucherId,
    required String fromAddress,
    required String toAddress,
    required TransactionType type,
    required double amount,
    required DateTime timestamp,
    required String blockchainTxId,
    String? note,
  }) = _VoucherTransaction;

  factory VoucherTransaction.fromJson(Map<String, dynamic> json) =>
      _$VoucherTransactionFromJson(json);
}
