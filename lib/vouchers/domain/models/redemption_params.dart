// lib/features/vouchers/domain/models/redemption_params.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'redemption_params.freezed.dart';
part 'redemption_params.g.dart';

@freezed
class RedemptionParams with _$RedemptionParams {
  const factory RedemptionParams({
    required String voucherId,
    required String merchantAddress,
    required double amount,
    String? note,
  }) = _RedemptionParams;

  factory RedemptionParams.fromJson(Map<String, dynamic> json) =>
      _$RedemptionParamsFromJson(json);
}
