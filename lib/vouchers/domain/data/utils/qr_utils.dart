// lib/features/vouchers/presentation/utils/qr_utils.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../models/redemption_params.dart';
import '../../models/voucher.dart';

class QrUtils {
  /// Generate QR code data for a voucher
  static String generateVoucherQrData(Voucher voucher, String issuerSignature) {
    final Map<String, dynamic> qrData = {
      'voucherId': voucher.id,
      'value': voucher.value,
      'remainingValue': voucher.remainingValue,
      'ownerAddress': voucher.ownerAddress,
      'expiryDate': voucher.expiryDate.toIso8601String(),
      'signature': issuerSignature,
    };

    return json.encode(qrData);
  }

  /// Parse QR code data into redemption parameters
  static RedemptionParams? parseRedemptionData(
      String qrData, String merchantAddress) {
    try {
      final Map<String, dynamic> data = json.decode(qrData);

      if (!data.containsKey('voucherId') ||
          !data.containsKey('remainingValue')) {
        return null;
      }

      return RedemptionParams(
        voucherId: data['voucherId'],
        merchantAddress: merchantAddress,
        amount: data['remainingValue'].toDouble(), // Default to full redemption
        note: 'Redeemed via QR code',
      );
    } catch (e) {
      return null;
    }
  }

  /// Generate a QR code widget for a voucher
  static Widget generateQrCodeWidget(String data, {double size = 200.0}) {
    return QrImageView(
      data: data,
      version: QrVersions.auto,
      size: size,
      backgroundColor: Colors.white,
      padding: EdgeInsets.all(16),
      embeddedImage: AssetImage('assets/images/logo.png'),
      embeddedImageStyle: QrEmbeddedImageStyle(
        size: Size(30, 30),
      ),
    );
  }
}
