// lib/features/vouchers/data/utils/secure_storage.dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';

class SecureStorageService {
  final FlutterSecureStorage _storage;

  SecureStorageService() : _storage = const FlutterSecureStorage();

  // Keys
  static const String _privateKeyPrefix = 'private_key_';
  static const String _seedPhraseKey = 'seed_phrase';

  // Store private key for an address
  Future<void> storePrivateKey(String address, String privateKey) async {
    await _storage.write(
      key: '$_privateKeyPrefix$address',
      value: privateKey,
    );
  }

  // Get private key for an address
  Future<String?> getPrivateKey(String address) async {
    return await _storage.read(key: '$_privateKeyPrefix$address');
  }

  // Store seed phrase
  Future<void> storeSeedPhrase(String seedPhrase) async {
    await _storage.write(key: _seedPhraseKey, value: seedPhrase);
  }

  // Get seed phrase
  Future<String?> getSeedPhrase() async {
    return await _storage.read(key: _seedPhraseKey);
  }

  // Store encrypted wallet data
  Future<void> storeWallet(
      String walletId, Map<String, dynamic> walletData) async {
    final String jsonData = json.encode(walletData);
    await _storage.write(key: 'wallet_$walletId', value: jsonData);
  }

  // Get encrypted wallet data
  Future<Map<String, dynamic>?> getWallet(String walletId) async {
    final String? jsonData = await _storage.read(key: 'wallet_$walletId');
    if (jsonData == null) return null;

    return json.decode(jsonData);
  }

  // Delete all secure storage items
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
