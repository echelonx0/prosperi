// lib/features/vouchers/index.dart
export 'voucher_feature.dart';
export 'domain/models/voucher.dart';
export 'domain/models/wallet.dart';
export '../vouchers/domain/models/blockchain_config.dart';
export '../vouchers/presentation/screens/voucher_screen.dart';
export 'presentation/screens/wallet_screen.dart';
export '../vouchers/presentation/screens/voucher_details_screen.dart';
export '../vouchers/presentation/screens/create_voucher_screen.dart';
export 'presentation/screens/merchant_qr_scanner.dart';

// Usage example for integrating with the main app:

/*
// In your main.dart or app initialization
void main() {
  // Create a ProviderContainer for the entire app
  final container = ProviderContainer();
  
  // Initialize the voucher feature with Lisk as the default blockchain
  VoucherFeature.initialize(container, BlockchainType.lisk);
  
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: MyApp(),
    ),
  );
}

// In your app navigation or menu
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      theme: ThemeData(
        primaryColor: AppTheme.primaryColor,
        // Other theme configurations
      ),
      home: HomeScreen(),
    );
  }
}

// In a screen where you want to navigate to the voucher feature
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Navigate to vouchers screen
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => VoucherFeature.getVouchersScreen('user_address_here'),
                  ),
                );
              },
              child: Text('My Vouchers'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Navigate to wallet screen
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => VoucherFeature.getWalletScreen('user_id_here'),
                  ),
                );
              },
              child: Text('My Wallet'),
            ),
          ],
        ),
      ),
    );
  }
}
*/
