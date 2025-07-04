// lib/features/vouchers/domain/models/voucher_creation_params.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'voucher_creation_params.freezed.dart';
part 'voucher_creation_params.g.dart';

@freezed
class VoucherCreationParams with _$VoucherCreationParams {
  const factory VoucherCreationParams({
    required double value,
    required DateTime expiryDate,
    required String issuerAddress,
    String? merchantName,
    String? description,
    String? imageUrl,
  }) = _VoucherCreationParams;

  factory VoucherCreationParams.fromJson(Map<String, dynamic> json) =>
      _$VoucherCreationParamsFromJson(json);
}
