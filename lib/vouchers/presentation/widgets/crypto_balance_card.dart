// lib/features/vouchers/presentation/widgets/crypto_balance_card.dart
import 'package:flutter/material.dart';
import '../../domain/models/wallet.dart';

class CryptoBalanceCard extends StatelessWidget {
  final CryptoBalance balance;
  final VoidCallback? onTap;

  const CryptoBalanceCard({
    Key? key,
    required this.balance,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final formatter = NumberFormat.currency(symbol: '\$');

    // Get crypto-specific details
    IconData icon;
    Color color;

    switch (balance.type) {
      case CryptoType.BTC:
        icon = Icons.currency_bitcoin;
        color = Colors.orange;
        break;
      case CryptoType.ETH:
        icon = Icons.account_balance_wallet;
        color = Colors.purple;
        break;
      case CryptoType.USDT:
        icon = Icons.monetization_on;
        color = Colors.green;
        break;
      case CryptoType.USDC:
        icon = Icons.monetization_on;
        color = Colors.blue;
        break;
    }

    return Card(
      elevation: 3,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 24,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      balance.type.toString().split('.').last,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      balance.address.isEmpty
                          ? 'No address configured'
                          : '${balance.address.substring(0, 6)}...${balance.address.substring(balance.address.length - 4)}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                balance.balance.toStringAsFixed(
                  balance.type == CryptoType.BTC ? 8 : 2,
                ),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
