// lib/features/vouchers/data/dto/solana_dto.dart

import '../../models/voucher.dart';

class SolanaVoucherDTO {
  final String id;
  final String issuerAddress;
  final String ownerAddress;
  final double value;
  final double remainingValue;
  final String expiryDate;
  final String status;
  final String createdAt;
  final String? merchantName;
  final String? description;
  final String? imageUrl;

  SolanaVoucherDTO({
    required this.id,
    required this.issuerAddress,
    required this.ownerAddress,
    required this.value,
    required this.remainingValue,
    required this.expiryDate,
    required this.status,
    required this.createdAt,
    this.merchantName,
    this.description,
    this.imageUrl,
  });

  factory SolanaVoucherDTO.fromJson(Map<String, dynamic> json) {
    return SolanaVoucherDTO(
      id: json['id'],
      issuerAddress: json['issuerAddress'],
      ownerAddress: json['ownerAddress'],
      value: json['value'].toDouble(),
      remainingValue: json['remainingValue'].toDouble(),
      expiryDate: json['expiryDate'],
      status: json['status'],
      createdAt: json['createdAt'],
      merchantName: json['merchantName'],
      description: json['description'],
      imageUrl: json['imageUrl'],
    );
  }

  Voucher toDomain() {
    return Voucher(
      id: id,
      issuerAddress: issuerAddress,
      ownerAddress: ownerAddress,
      value: value,
      remainingValue: remainingValue,
      expiryDate: DateTime.parse(expiryDate),
      status: _mapStatusToDomain(status),
      createdAt: DateTime.parse(createdAt),
      merchantName: merchantName,
      description: description,
      imageUrl: imageUrl,
    );
  }

  VoucherStatus _mapStatusToDomain(String status) {
    switch (status) {
      case 'created':
        return VoucherStatus.created;
      case 'purchased':
        return VoucherStatus.purchased;
      case 'transferred':
        return VoucherStatus.transferred;
      case 'partiallyRedeemed':
        return VoucherStatus.partiallyRedeemed;
      case 'fullyRedeemed':
        return VoucherStatus.fullyRedeemed;
      case 'expired':
        return VoucherStatus.expired;
      default:
        return VoucherStatus.created;
    }
  }
}
