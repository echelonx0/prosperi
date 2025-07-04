// lib/features/vouchers/presentation/screens/transfer_voucher_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../utilities/prosperi_theme.dart';
import '../providers/voucher_providers.dart';
import '../providers/voucher_notifiers.dart';

import 'package:mobile_scanner/mobile_scanner.dart';

class TransferVoucherScreen extends ConsumerStatefulWidget {
  final String voucherId;

  const TransferVoucherScreen({
    Key? key,
    required this.voucherId,
  }) : super(key: key);

  @override
  ConsumerState<TransferVoucherScreen> createState() =>
      _TransferVoucherScreenState();
}

class _TransferVoucherScreenState extends ConsumerState<TransferVoucherScreen> {
  final _addressController = TextEditingController();
  bool _isScanning = false;

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final voucherAsync = ref.watch(voucherProvider(widget.voucherId));
    final transferState = ref.watch(transferVoucherProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Transfer Voucher'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: voucherAsync.when(
        data: (voucher) => SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Voucher summary
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Transferring Voucher',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        voucher.merchantName ?? 'Gift Voucher',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '\$${voucher.remainingValue.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 18,
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 24),

              // Address input
              TextField(
                controller: _addressController,
                decoration:
                    AppTheme.inputDecoration('Recipient Address').copyWith(
                  suffixIcon: IconButton(
                    icon: Icon(Icons.qr_code_scanner),
                    onPressed: () {
                      setState(() {
                        _isScanning = true;
                      });
                    },
                  ),
                ),
              ),

              SizedBox(height: 16),

              // Scanner
              if (_isScanning)
                Container(
                  height: 300,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Stack(
                    children: [
                      MobileScanner(
                        controller: MobileScannerController(),
                        onDetect: (capture) {
                          final List<Barcode> barcodes = capture.barcodes;
                          if (barcodes.isEmpty) return;

                          final String? code = barcodes.first.rawValue;
                          if (code == null) return;

                          // Assuming the QR code contains just the address
                          setState(() {
                            _addressController.text = code;
                            _isScanning = false;
                          });
                        },
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: CircleAvatar(
                          backgroundColor: Colors.black54,
                          child: IconButton(
                            icon: Icon(Icons.close, color: Colors.white),
                            onPressed: () {
                              setState(() {
                                _isScanning = false;
                              });
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              SizedBox(height: 32),

              // Transfer button
              if (transferState.failure != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    'Error: ${transferState.failure!.message}',
                    style: TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                ),

              if (transferState.transaction != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green, size: 48),
                        SizedBox(height: 16),
                        Text(
                          'Voucher Transferred Successfully!',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[800],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Transaction ID: ${transferState.transaction!.id}',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: AppTheme.primaryColor,
                ),
                onPressed:
                    transferState.isLoading || transferState.transaction != null
                        ? null
                        : () => _transferVoucher(),
                child: transferState.isLoading
                    ? CircularProgressIndicator(color: Colors.white)
                    : transferState.transaction != null
                        ? Text('Done')
                        : Text('Transfer Voucher'),
              ),

              if (transferState.transaction != null)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text('Back to Voucher Details'),
                  ),
                ),
            ],
          ),
        ),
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
                  ref.refresh(voucherProvider(widget.voucherId));
                },
                child: Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _transferVoucher() {
    final address = _addressController.text.trim();
    if (address.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please enter a recipient address'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    ref.read(transferVoucherProvider.notifier).transferVoucher(
          widget.voucherId,
          address,
        );
  }
}
