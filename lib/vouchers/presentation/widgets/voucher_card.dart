// lib/features/vouchers/presentation/widgets/voucher_card.dart
import 'package:flutter/material.dart';
import '../../../../utilities/prosperi_theme.dart';
import '../../domain/models/voucher.dart';
import 'package:intl/intl.dart';

import '../screens/voucher_details_screen.dart';

class VoucherCard extends StatelessWidget {
  final Voucher voucher;

  const VoucherCard({
    Key? key,
    required this.voucher,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.currency(symbol: '\$');
    final expiryDateFormatted =
        DateFormat('MMM dd, yyyy').format(voucher.expiryDate);
    final isExpired = voucher.expiryDate.isBefore(DateTime.now());
    final isFullyRedeemed = voucher.status == VoucherStatus.fullyRedeemed;
    final isDisabled = isExpired || isFullyRedeemed;

    Color statusColor;
    String statusText;

    switch (voucher.status) {
      case VoucherStatus.created:
        statusColor = Colors.blue;
        statusText = 'Available';
        break;
      case VoucherStatus.purchased:
        statusColor = Colors.green;
        statusText = 'Purchased';
        break;
      case VoucherStatus.transferred:
        statusColor = Colors.purple;
        statusText = 'Transferred';
        break;
      case VoucherStatus.partiallyRedeemed:
        statusColor = Colors.orange;
        statusText = 'Partially Redeemed';
        break;
      case VoucherStatus.fullyRedeemed:
        statusColor = Colors.red;
        statusText = 'Redeemed';
        break;
      case VoucherStatus.expired:
        statusColor = Colors.grey;
        statusText = 'Expired';
        break;
    }

    if (isExpired && voucher.status != VoucherStatus.expired) {
      statusColor = Colors.grey;
      statusText = 'Expired';
    }

    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: isDisabled
            ? null
            : () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => VoucherDetailsScreen(voucherId: voucher.id),
                  ),
                );
              },
        child: Container(
          decoration: BoxDecoration(
            gradient: isDisabled
                ? LinearGradient(
                    colors: [Colors.grey[300]!, Colors.grey[400]!],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : AppTheme.primaryGradient,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      voucher.merchantName ?? 'Gift Voucher',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Chip(
                      label: Text(
                        statusText,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      backgroundColor: statusColor,
                      padding: EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  formatter.format(voucher.remainingValue),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (voucher.value != voucher.remainingValue)
                  Text(
                    'Original value: ${formatter.format(voucher.value)}',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      voucher.description ?? '',
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                    Text(
                      'Expires: $expiryDateFormatted',
                      style: TextStyle(
                        color: isExpired ? Colors.red[100] : Colors.white70,
                        fontWeight:
                            isExpired ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
