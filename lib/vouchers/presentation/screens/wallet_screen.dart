// lib/features/vouchers/presentation/screens/wallet_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../utilities/prosperi_theme.dart';

import '../providers/qr_scanner_screen.dart';
import '../providers/wallet_providers.dart';
import '../widgets/crypto_balance_card.dart';
import '../../domain/models/wallet.dart';
import 'package:intl/intl.dart';

class WalletScreen extends ConsumerWidget {
  final String userId;

  const WalletScreen({
    Key? key,
    required this.userId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final walletAsync = ref.watch(userWalletProvider(userId));

    return Scaffold(
      appBar: AppBar(
        title: Text('Wallet'),
        backgroundColor: AppTheme.primaryColor,
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              // Navigate to wallet settings
            },
          ),
        ],
      ),
      body: walletAsync.when(
        data: (wallet) => _buildWalletContent(context, ref, wallet),
        loading: () => Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 60, color: Colors.red),
              SizedBox(height: 16),
              Text(
                'Failed to load wallet',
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
                  ref.refresh(userWalletProvider(userId));
                },
                child: Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWalletContent(
      BuildContext context, WidgetRef ref, Wallet wallet) {
    final formatter = NumberFormat.currency(symbol: '/');
    final totalUsdValue = wallet.getTotalBalanceInUsd();

    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Total Balance Card
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Balance',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  formatter.format(totalUsdValue),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton.icon(
                      icon: Icon(Icons.add),
                      label: Text('Deposit'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppTheme.primaryColor,
                        elevation: 0,
                      ),
                      onPressed: () {
                        // Navigate to deposit screen
                      },
                    ),
                    ElevatedButton.icon(
                      icon: Icon(Icons.send),
                      label: Text('Send'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppTheme.primaryColor,
                        elevation: 0,
                      ),
                      onPressed: () {
                        // Navigate to send crypto screen
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 24),

          // Vouchers Button
          OutlinedButton.icon(
            icon: Icon(Icons.card_giftcard),
            label: Text('View My Vouchers'),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              side: BorderSide(color: AppTheme.primaryColor),
              minimumSize: Size(double.infinity, 0),
            ),
            onPressed: () {
              // Navigate to vouchers screen
            },
          ),

          // Scan Button (for merchants)
          SizedBox(height: 12),
          ElevatedButton.icon(
            icon: Icon(Icons.qr_code_scanner),
            label: Text('Scan Voucher to Redeem'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              backgroundColor: AppTheme.secondaryColor,
              minimumSize: Size(double.infinity, 0),
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => QrScannerScreen(
                    merchantAddress: wallet.cryptoBalances.first.address,
                  ),
                ),
              );
            },
          ),

          SizedBox(height: 32),

          // Crypto Balance List
          Text(
            'My Crypto',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          ...wallet.cryptoBalances
              .map((balance) => CryptoBalanceCard(
                    balance: balance,
                    onTap: () {
                      // Navigate to crypto details
                    },
                  ))
              .toList(),

          // Add new crypto button
          Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            child: TextButton.icon(
              icon: Icon(Icons.add_circle_outline),
              label: Text('Add New Cryptocurrency'),
              onPressed: () {
                // Show crypto selection dialog
              },
            ),
          ),

          SizedBox(height: 16),

          // Backup reminder if needed
          if (!wallet.isBackedUp)
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.warning_amber, color: Colors.orange),
                      SizedBox(width: 8),
                      Text(
                        'Backup Your Wallet',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.orange[800],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Secure your funds by backing up your wallet seed phrase.',
                    style: TextStyle(color: Colors.orange[800]),
                  ),
                  SizedBox(height: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                    onPressed: () {
                      // Navigate to backup wallet screen
                    },
                    child: Text('Backup Now'),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
