// lib/features/vouchers/domain/models/voucher.dart
// Fixed version with all required part directives

import 'package:freezed_annotation/freezed_annotation.dart';

// Add all required part directives
part 'voucher.freezed.dart';
part 'voucher.g.dart';

enum VoucherStatus {
  created,
  purchased,
  transferred,
  partiallyRedeemed,
  fullyRedeemed,
  expired
}

@freezed
class Voucher with _$Voucher {
  const factory Voucher({
    required String id,
    required String issuerAddress,
    required String ownerAddress,
    required double value,
    required double remainingValue,
    required DateTime expiryDate,
    required VoucherStatus status,
    required DateTime createdAt,
    String? merchantName,
    String? description,
    String? imageUrl,
  }) = _Voucher;

  factory Voucher.fromJson(Map<String, dynamic> json) =>
      _$VoucherFromJson(json);
}
