// lib/features/vouchers/presentation/screens/voucher_details_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../utilities/prosperi_theme.dart';
import '../../domain/data/utils/qr_utils.dart';
import '../providers/voucher_providers.dart';
import '../../domain/models/voucher.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import 'transfer_voucher_screen.dart';

class VoucherDetailsScreen extends ConsumerWidget {
  final String voucherId;

  const VoucherDetailsScreen({
    Key? key,
    required this.voucherId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final voucherAsync = ref.watch(voucherProvider(voucherId));
    final qrCodeAsync = ref.watch(voucherQrCodeProvider(voucherId));

    return Scaffold(
      appBar: AppBar(
        title: Text('Voucher Details'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: voucherAsync.when(
        data: (voucher) =>
            _buildVoucherDetails(context, ref, voucher, qrCodeAsync),
        loading: () => Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 60, color: Colors.red),
              SizedBox(height: 16),
              Text(
                'Failed to load voucher details',
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 8),
              Text(
                error.toString(),
                style: TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.refresh(voucherProvider(voucherId));
                },
                child: Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVoucherDetails(
    BuildContext context,
    WidgetRef ref,
    Voucher voucher,
    AsyncValue<String> qrCodeAsync,
  ) {
    final formatter = NumberFormat.currency(symbol: '\$');
    final expiryDateFormatted =
        DateFormat('MMMM dd, yyyy').format(voucher.expiryDate);
    final isExpired = voucher.expiryDate.isBefore(DateTime.now());
    final isFullyRedeemed = voucher.status == VoucherStatus.fullyRedeemed;
    final isDisabled = isExpired || isFullyRedeemed;

    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // QR Code section
          Center(
            child: qrCodeAsync.when(
              data: (qrCodeData) => Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: QrUtils.generateQrCodeWidget(qrCodeData, size: 200),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Scan to redeem',
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              loading: () => Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, stack) => Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.error, color: Colors.red),
                      SizedBox(height: 8),
                      Text(
                        'Failed to load QR code',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 32),

          // Voucher details
          Text(
            voucher.merchantName ?? 'Gift Voucher',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (voucher.description != null) ...[
            SizedBox(height: 8),
            Text(
              voucher.description!,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
              ),
            ),
          ],
          SizedBox(height: 24),

          // Value and expiry
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Value',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  Text(
                    formatter.format(voucher.remainingValue),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  if (voucher.value != voucher.remainingValue)
                    Text(
                      'Original: ${formatter.format(voucher.value)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Expires',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  Text(
                    expiryDateFormatted,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isExpired ? Colors.red : null,
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 32),

          // Action buttons
          if (!isDisabled) ...[
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.send),
                    label: Text('Transfer'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              TransferVoucherScreen(voucherId: voucherId),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.share),
                    label: Text('Share'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.secondaryColor,
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () {
                      qrCodeAsync.whenData((qrCodeData) {
                        Share.share(
                          'Here\'s a voucher for ${formatter.format(voucher.remainingValue)}! ' +
                              'Use this code to redeem: $qrCodeData',
                        );
                      });
                    },
                  ),
                ),
              ],
            ),
          ] else ...[
            // Disabled message
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    isExpired ? Icons.access_time : Icons.check_circle,
                    color: isExpired ? Colors.red : Colors.green,
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      isExpired
                          ? 'This voucher has expired and can no longer be used.'
                          : 'This voucher has been fully redeemed.',
                      style: TextStyle(color: Colors.grey[800]),
                    ),
                  ),
                ],
              ),
            ),
          ],

          SizedBox(height: 32),

          // Transaction history button
          OutlinedButton.icon(
            icon: Icon(Icons.history),
            label: Text('View Transaction History'),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 12),
              side: BorderSide(color: AppTheme.primaryColor),
            ),
            onPressed: () {
              // Navigate to transaction history screen
            },
          ),
        ],
      ),
    );
  }
}
