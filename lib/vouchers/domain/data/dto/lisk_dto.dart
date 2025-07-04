// lib/features/vouchers/data/dto/lisk_dto.dart

import '../../models/voucher.dart';
import '../../models/voucher_transaction.dart';

class LiskVoucherDTO {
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

  LiskVoucherDTO({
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

  factory LiskVoucherDTO.fromJson(Map<String, dynamic> json) {
    return LiskVoucherDTO(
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

class LiskTransactionDTO {
  final String id;
  final String voucherId;
  final String fromAddress;
  final String toAddress;
  final String type;
  final double amount;
  final String timestamp;
  final String blockchainTxId;
  final String? note;

  LiskTransactionDTO({
    required this.id,
    required this.voucherId,
    required this.fromAddress,
    required this.toAddress,
    required this.type,
    required this.amount,
    required this.timestamp,
    required this.blockchainTxId,
    this.note,
  });

  factory LiskTransactionDTO.fromJson(Map<String, dynamic> json) {
    return LiskTransactionDTO(
      id: json['id'],
      voucherId: json['voucherId'],
      fromAddress: json['fromAddress'],
      toAddress: json['toAddress'],
      type: json['type'],
      amount: json['amount'].toDouble(),
      timestamp: json['timestamp'],
      blockchainTxId: json['blockchainTxId'],
      note: json['note'],
    );
  }

  VoucherTransaction toDomain() {
    return VoucherTransaction(
      id: id,
      voucherId: voucherId,
      fromAddress: fromAddress,
      toAddress: toAddress,
      type: _mapTypeToDomain(type),
      amount: amount,
      timestamp: DateTime.parse(timestamp),
      blockchainTxId: blockchainTxId,
      note: note,
    );
  }

  TransactionType _mapTypeToDomain(String type) {
    switch (type) {
      case 'creation':
        return TransactionType.creation;
      case 'purchase':
        return TransactionType.purchase;
      case 'transfer':
        return TransactionType.transfer;
      case 'redemption':
        return TransactionType.redemption;
      default:
        return TransactionType.creation;
    }
  }
}
