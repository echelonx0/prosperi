// lib/features/vouchers/presentation/screens/qr_scanner_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../domain/data/utils/qr_utils.dart';

import 'voucher_notifiers.dart';

import '../../domain/models/redemption_params.dart';

class QrScannerScreen extends ConsumerStatefulWidget {
  final String merchantAddress;

  const QrScannerScreen({
    Key? key,
    required this.merchantAddress,
  }) : super(key: key);

  @override
  ConsumerState<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends ConsumerState<QrScannerScreen> {
  MobileScannerController controller = MobileScannerController();
  bool _isProcessing = false;
  bool _isTorchOn = false;
  bool _isFrontCamera = false;

  @override
  Widget build(BuildContext context) {
    final redeemState = ref.watch(redeemVoucherProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Scan Voucher'),
        actions: [
          IconButton(
            icon: Icon(
              _isTorchOn ? Icons.flash_on : Icons.flash_off,
              color: _isTorchOn ? Colors.yellow : Colors.grey,
            ),
            onPressed: _toggleTorch,
          ),
          IconButton(
            icon: Icon(
              _isFrontCamera ? Icons.camera_front : Icons.camera_rear,
            ),
            onPressed: _switchCamera,
          ),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: controller,
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              if (_isProcessing || barcodes.isEmpty) return;

              final String? code = barcodes.first.rawValue;
              if (code == null) return;

              setState(() => _isProcessing = true);
              _handleScannedCode(code);
            },
          ),
          if (_isProcessing || redeemState.isLoading)
            Container(
              color: Colors.black54,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          if (redeemState.failure != null)
            Container(
              color: Colors.black54,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.error_outline, color: Colors.red, size: 60),
                    SizedBox(height: 16),
                    Text(
                      'Error: ${redeemState.failure!.message}',
                      style: TextStyle(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        ref.read(redeemVoucherProvider.notifier);
                        setState(() => _isProcessing = false);
                      },
                      child: Text('Try Again'),
                    ),
                  ],
                ),
              ),
            ),
          if (redeemState.transaction != null)
            Container(
              color: Colors.black54,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 60),
                    SizedBox(height: 16),
                    Text(
                      'Voucher Redeemed Successfully',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Amount: ${redeemState.transaction!.amount}',
                      style: TextStyle(color: Colors.white),
                    ),
                    Text(
                      'Transaction ID: ${redeemState.transaction!.id}',
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop(redeemState.transaction);
                      },
                      child: Text('Done'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _toggleTorch() async {
    try {
      await controller.toggleTorch();
      setState(() {
        _isTorchOn = !_isTorchOn;
      });
    } catch (e) {
      // Handle error if torch is not available
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Torch not available'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  void _switchCamera() async {
    try {
      await controller.switchCamera();
      setState(() {
        _isFrontCamera = !_isFrontCamera;
      });
    } catch (e) {
      // Handle error if camera switch is not available
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Camera switch not available'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  void _handleScannedCode(String code) {
    final RedemptionParams? params = QrUtils.parseRedemptionData(
      code,
      widget.merchantAddress,
    );

    if (params != null) {
      ref.read(redeemVoucherProvider.notifier).redeemVoucher(params);
    } else {
      setState(() => _isProcessing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Invalid QR code data'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
