// lib/features/vouchers/presentation/screens/vouchers_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../utilities/prosperi_theme.dart';
import '../widgets/voucher_list.dart';

import 'create_voucher_screen.dart';

class VouchersScreen extends ConsumerWidget {
  final String userAddress; // Current user's blockchain address

  const VouchersScreen({
    Key? key,
    required this.userAddress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Vouchers'),
        backgroundColor: AppTheme.primaryColor,
        actions: [
          IconButton(
            icon: Icon(Icons.qr_code_scanner),
            onPressed: () {
              // Navigate to QR scanner for redemption
              // Only merchants should have access to this
            },
          ),
        ],
      ),
      body: VoucherList(ownerAddress: userAddress),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.primaryColor,
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => CreateVoucherScreen(),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
