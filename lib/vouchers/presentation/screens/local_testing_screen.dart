// lib/features/vouchers/presentation/screens/local_testing_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../utilities/prosperi_theme.dart';
import '../../domain/models/voucher.dart';
import '../providers/local_testing_providers.dart';
import '../providers/voucher_notifiers.dart';
import '../../domain/models/voucher_creation_params.dart';
import '../../domain/models/redemption_params.dart';
import 'package:intl/intl.dart';

class LocalTestingScreen extends ConsumerStatefulWidget {
  const LocalTestingScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<LocalTestingScreen> createState() => _LocalTestingScreenState();
}

class _LocalTestingScreenState extends ConsumerState<LocalTestingScreen> {
  final _valueController = TextEditingController(text: '10.0');
  final _voucherIdController = TextEditingController(text: '1');
  final _redeemAmountController = TextEditingController(text: '5.0');

  @override
  void initState() {
    super.initState();
    // Enable local testing mode
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(isLocalTestingProvider.notifier).state = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(localTestingConfigProvider);
    final createState = ref.watch(createVoucherProvider);
    final redeemState = ref.watch(redeemVoucherProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Local Testing'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Configuration info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Local Configuration',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    SizedBox(height: 12),
                    _buildConfigRow('RPC URL', config['rpcUrl']!),
                    _buildConfigRow('Contract', config['contractAddress']!),
                    _buildConfigRow('Test Account', config['testAccount']!),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Create Voucher Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Create Test Voucher',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    SizedBox(height: 16),
                    TextField(
                      controller: _valueController,
                      decoration: AppTheme.inputDecoration('Value (ETH)'),
                      keyboardType:
                          TextInputType.numberWithOptions(decimal: true),
                    ),
                    SizedBox(height: 16),
                    if (createState.failure != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Text(
                          'Error: ${createState.failure!.message}',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    if (createState.voucher != null)
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.green),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Voucher Created Successfully!',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green[800],
                              ),
                            ),
                            SizedBox(height: 8),
                            Text('ID: ${createState.voucher!.id}'),
                            Text('Value: ${createState.voucher!.value} ETH'),
                            Text('Owner: ${createState.voucher!.ownerAddress}'),
                          ],
                        ),
                      ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        minimumSize: Size(double.infinity, 50),
                      ),
                      onPressed:
                          createState.isLoading ? null : _createTestVoucher,
                      child: createState.isLoading
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text('Create Voucher'),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Test Voucher Operations
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Test Voucher Operations',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _voucherIdController,
                            decoration: AppTheme.inputDecoration('Voucher ID'),
                          ),
                        ),
                        SizedBox(width: 12),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.secondaryColor,
                          ),
                          onPressed: () => _getVoucherInfo(),
                          child: Text('Get Info'),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                            ),
                            onPressed: () => _validateVoucher(),
                            child: Text('Validate'),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                            ),
                            onPressed: () => _getVouchersByOwner(),
                            child: Text('Get By Owner'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Redeem Voucher Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Redeem Test Voucher',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    SizedBox(height: 16),
                    TextField(
                      controller: _redeemAmountController,
                      decoration:
                          AppTheme.inputDecoration('Amount to Redeem (ETH)'),
                      keyboardType:
                          TextInputType.numberWithOptions(decimal: true),
                    ),
                    SizedBox(height: 16),
                    if (redeemState.failure != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Text(
                          'Error: ${redeemState.failure!.message}',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    if (redeemState.transaction != null)
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.green),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Voucher Redeemed Successfully!',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green[800],
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                                'TX: ${redeemState.transaction!.blockchainTxId}'),
                            Text(
                                'Amount: ${redeemState.transaction!.amount} ETH'),
                          ],
                        ),
                      ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                            onPressed:
                                redeemState.isLoading ? null : _redeemPartial,
                            child: redeemState.isLoading
                                ? CircularProgressIndicator(color: Colors.white)
                                : Text('Redeem Partial'),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red[700],
                            ),
                            onPressed:
                                redeemState.isLoading ? null : _redeemFull,
                            child: redeemState.isLoading
                                ? CircularProgressIndicator(color: Colors.white)
                                : Text('Redeem Full'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Command line equivalents
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Command Line Equivalents',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Create Voucher:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'cast send \$CONTRACT "createVoucher(address,uint256,uint256)" ${config['testAccount']} [VALUE_IN_WEI] [EXPIRY_TIMESTAMP] --rpc-url ${config['rpcUrl']} --private-key ${config['privateKey']}',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Get Voucher Info:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'cast call \$CONTRACT "getVoucher(uint256)" [VOUCHER_ID] --rpc-url ${config['rpcUrl']}',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfigRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _createTestVoucher() {
    final value = double.tryParse(_valueController.text) ?? 10.0;
    final config = ref.read(localTestingConfigProvider);

    final params = VoucherCreationParams(
      value: value,
      expiryDate: DateTime.now().add(Duration(days: 365)),
      issuerAddress: config['testAccount']!,
      merchantName: 'Test Merchant',
      description: 'Test voucher created from Flutter app',
    );

    ref.read(createVoucherProvider.notifier).createVoucher(params);
  }

  void _getVoucherInfo() async {
    final voucherId = _voucherIdController.text;
    if (voucherId.isEmpty) return;

    final repository = ref.read(localTestingRepositoryProvider);
    final result = await repository.getVoucher(voucherId);

    result.fold(
      (failure) => _showSnackBar('Error: ${failure.message}', Colors.red),
      (voucher) => _showVoucherInfo(voucher),
    );
  }

  void _validateVoucher() async {
    final voucherId = _voucherIdController.text;
    if (voucherId.isEmpty) return;

    final repository = ref.read(localTestingRepositoryProvider);
    final result = await repository.validateVoucher(voucherId);

    result.fold(
      (failure) => _showSnackBar('Error: ${failure.message}', Colors.red),
      (isValid) => _showSnackBar(
        'Voucher ${isValid ? 'is valid' : 'is invalid'}',
        isValid ? Colors.green : Colors.red,
      ),
    );
  }

  void _getVouchersByOwner() async {
    final config = ref.read(localTestingConfigProvider);
    final repository = ref.read(localTestingRepositoryProvider);

    final result = await repository.getVouchersByOwner(config['testAccount']!);

    result.fold(
      (failure) => _showSnackBar('Error: ${failure.message}', Colors.red),
      (vouchers) => _showVouchersList(vouchers),
    );
  }

  void _redeemPartial() {
    final voucherId = _voucherIdController.text;
    final amount = double.tryParse(_redeemAmountController.text) ?? 0.0;

    if (voucherId.isEmpty || amount <= 0) {
      _showSnackBar('Please enter valid voucher ID and amount', Colors.red);
      return;
    }

    final config = ref.read(localTestingConfigProvider);
    final params = RedemptionParams(
      voucherId: voucherId,
      merchantAddress: config['testAccount']!,
      amount: amount,
      note: 'Partial redemption from Flutter app',
    );

    ref.read(redeemVoucherProvider.notifier).redeemVoucher(params);
  }

  void _redeemFull() {
    final voucherId = _voucherIdController.text;

    if (voucherId.isEmpty) {
      _showSnackBar('Please enter voucher ID', Colors.red);
      return;
    }

    final config = ref.read(localTestingConfigProvider);
    final params = RedemptionParams(
      voucherId: voucherId,
      merchantAddress: config['testAccount']!,
      amount: 0, // 0 means full redemption
      note: 'Full redemption from Flutter app',
    );

    ref.read(redeemVoucherProvider.notifier).redeemVoucher(params);
  }

  void _showSnackBar(String message, Color backgroundColor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
      ),
    );
  }

  void _showVoucherInfo(Voucher voucher) {
    final formatter = NumberFormat.currency(symbol: 'ETH ');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Voucher Information'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ID: ${voucher.id}'),
            Text('Value: ${formatter.format(voucher.value)}'),
            Text('Remaining: ${formatter.format(voucher.remainingValue)}'),
            Text('Status: ${voucher.status.toString().split('.').last}'),
            Text('Owner: ${voucher.ownerAddress}'),
            Text('Issuer: ${voucher.issuerAddress}'),
            Text(
                'Expires: ${DateFormat('yyyy-MM-dd HH:mm').format(voucher.expiryDate)}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showVouchersList(List<Voucher> vouchers) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Vouchers (${vouchers.length})'),
        content: Container(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: vouchers.length,
            itemBuilder: (context, index) {
              final voucher = vouchers[index];
              return ListTile(
                title: Text('Voucher ${voucher.id}'),
                subtitle: Text('${voucher.remainingValue} ETH'),
                trailing: Text(voucher.status.toString().split('.').last),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _valueController.dispose();
    _voucherIdController.dispose();
    _redeemAmountController.dispose();
    super.dispose();
  }
}
