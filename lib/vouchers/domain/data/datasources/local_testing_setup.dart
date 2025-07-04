// lib/features/vouchers/data/datasources/local_ethereum_api.dart
import 'dart:convert';

import 'package:web3dart/web3dart.dart';
import 'package:http/http.dart' as http;

import '../../models/redemption_params.dart';
import '../../models/voucher.dart';
import '../../models/voucher_creation_params.dart';
import '../../models/voucher_transaction.dart';

class LocalEthereumApi {
  final Web3Client _client;
  final String _contractAddress;
  final String _privateKey;
  late final DeployedContract _contract;
  late final EthereumAddress _fromAddress;
  late final Credentials _credentials;

  LocalEthereumApi({
    required String rpcUrl,
    required String contractAddress,
    required String privateKey,
  }) : _client = Web3Client(rpcUrl, http.Client()),
       _contractAddress = contractAddress,
       _privateKey = privateKey {
    _initializeContract();
  }

  void _initializeContract() {
    _credentials = EthPrivateKey.fromHex(_privateKey);
    _fromAddress = _credentials.address;

    // Contract ABI - simplified version based on your Voucher.sol
    const contractAbi = '''
    [
      {
        "inputs": [
          {"internalType": "address", "name": "to", "type": "address"},
          {"internalType": "uint256", "name": "value", "type": "uint256"},
          {"internalType": "uint256", "name": "expiry", "type": "uint256"}
        ],
        "name": "createVoucher",
        "outputs": [{"internalType": "uint256", "name": "tokenId", "type": "uint256"}],
        "stateMutability": "nonpayable",
        "type": "function"
      },
      {
        "inputs": [{"internalType": "uint256", "name": "tokenId", "type": "uint256"}],
        "name": "redeemVoucher",
        "outputs": [],
        "stateMutability": "nonpayable",
        "type": "function"
      },
      {
        "inputs": [
          {"internalType": "uint256", "name": "tokenId", "type": "uint256"},
          {"internalType": "uint256", "name": "amount", "type": "uint256"}
        ],
        "name": "redeemVoucherPartial",
        "outputs": [],
        "stateMutability": "nonpayable",
        "type": "function"
      },
      {
        "inputs": [{"internalType": "uint256", "name": "tokenId", "type": "uint256"}],
        "name": "getVoucher",
        "outputs": [
          {"internalType": "uint256", "name": "value", "type": "uint256"},
          {"internalType": "uint256", "name": "redeemed", "type": "uint256"},
          {"internalType": "uint256", "name": "expiry", "type": "uint256"},
          {"internalType": "bool", "name": "active", "type": "bool"},
          {"internalType": "address", "name": "issuer", "type": "address"}
        ],
        "stateMutability": "view",
        "type": "function"
      },
      {
        "inputs": [{"internalType": "uint256", "name": "tokenId", "type": "uint256"}],
        "name": "isValid",
        "outputs": [{"internalType": "bool", "name": "valid", "type": "bool"}],
        "stateMutability": "view",
        "type": "function"
      },
      {
        "inputs": [{"internalType": "uint256", "name": "tokenId", "type": "uint256"}],
        "name": "ownerOf",
        "outputs": [{"internalType": "address", "name": "", "type": "address"}],
        "stateMutability": "view",
        "type": "function"
      },
      {
        "inputs": [{"internalType": "address", "name": "owner", "type": "address"}],
        "name": "getVouchersByOwner",
        "outputs": [{"internalType": "uint256[]", "name": "tokenIds", "type": "uint256[]"}],
        "stateMutability": "view",
        "type": "function"
      },
      {
        "anonymous": false,
        "inputs": [
          {"indexed": true, "internalType": "uint256", "name": "tokenId", "type": "uint256"},
          {"indexed": true, "internalType": "address", "name": "issuer", "type": "address"},
          {"indexed": true, "internalType": "address", "name": "recipient", "type": "address"},
          {"indexed": false, "internalType": "uint256", "name": "value", "type": "uint256"},
          {"indexed": false, "internalType": "uint256", "name": "expiry", "type": "uint256"}
        ],
        "name": "VoucherCreated",
        "type": "event"
      },
      {
        "anonymous": false,
        "inputs": [
          {"indexed": true, "internalType": "uint256", "name": "tokenId", "type": "uint256"},
          {"indexed": true, "internalType": "address", "name": "redeemer", "type": "address"},
          {"indexed": false, "internalType": "uint256", "name": "amount", "type": "uint256"},
          {"indexed": false, "internalType": "uint256", "name": "remainingValue", "type": "uint256"}
        ],
        "name": "VoucherRedeemed",
        "type": "event"
      }
    ]
    ''';

    _contract = DeployedContract(
      ContractAbi.fromJson(contractAbi, 'Voucher'),
      EthereumAddress.fromHex(_contractAddress),
    );
  }

  Future<Voucher> createVoucher(VoucherCreationParams params) async {
    try {
      final createVoucherFunction = _contract.function('createVoucher');
      final recipientAddress = EthereumAddress.fromHex(params.issuerAddress);
      final value = BigInt.from(params.value * 1e18); // Convert to wei
      final expiry = BigInt.from(
        params.expiryDate.millisecondsSinceEpoch ~/ 1000,
      );

      final result = await _client.sendTransaction(
        _credentials,
        Transaction.callContract(
          contract: _contract,
          function: createVoucherFunction,
          parameters: [recipientAddress, value, expiry],
        ),
        chainId: 31337, // Anvil chain ID
      );

      // Wait for transaction to be mined
      final receipt = await _client.getTransactionReceipt(result);

      // Get the token ID from the transaction receipt
      final tokenId = _parseTokenIdFromReceipt(receipt!);

      return Voucher(
        id: tokenId.toString(),
        issuerAddress: _fromAddress.hex,
        ownerAddress: params.issuerAddress,
        value: params.value,
        remainingValue: params.value,
        expiryDate: params.expiryDate,
        status: VoucherStatus.created,
        createdAt: DateTime.now(),
        merchantName: params.merchantName,
        description: params.description,
        imageUrl: params.imageUrl,
      );
    } catch (e) {
      throw Exception('Failed to create voucher: ${e.toString()}');
    }
  }

  Future<Voucher> getVoucher(String voucherId) async {
    try {
      final getVoucherFunction = _contract.function('getVoucher');
      final tokenId = BigInt.parse(voucherId);

      final result = await _client.call(
        contract: _contract,
        function: getVoucherFunction,
        params: [tokenId],
      );

      final value = (result[0] as BigInt).toDouble() / 1e18;
      final redeemed = (result[1] as BigInt).toDouble() / 1e18;
      final expiry = result[2] as BigInt;
      final active = result[3] as bool;
      final issuer = result[4] as EthereumAddress;

      // Get owner
      final ownerFunction = _contract.function('ownerOf');
      final ownerResult = await _client.call(
        contract: _contract,
        function: ownerFunction,
        params: [tokenId],
      );
      final owner = ownerResult[0] as EthereumAddress;

      return Voucher(
        id: voucherId,
        issuerAddress: issuer.hex,
        ownerAddress: owner.hex,
        value: value,
        remainingValue: value - redeemed,
        expiryDate: DateTime.fromMillisecondsSinceEpoch(expiry.toInt() * 1000),
        status: _getVoucherStatus(active, redeemed, value),
        createdAt: DateTime.now(), // This would need to be tracked separately
        merchantName: null,
        description: null,
        imageUrl: null,
      );
    } catch (e) {
      throw Exception('Failed to get voucher: ${e.toString()}');
    }
  }

  Future<List<Voucher>> getVouchersByOwner(String ownerAddress) async {
    try {
      final getVouchersFunction = _contract.function('getVouchersByOwner');
      final owner = EthereumAddress.fromHex(ownerAddress);

      final result = await _client.call(
        contract: _contract,
        function: getVouchersFunction,
        params: [owner],
      );

      final tokenIds = result[0] as List<dynamic>;

      List<Voucher> vouchers = [];
      for (var tokenId in tokenIds) {
        try {
          final voucher = await getVoucher(tokenId.toString());
          vouchers.add(voucher);
        } catch (e) {
          // Skip invalid vouchers
          continue;
        }
      }

      return vouchers;
    } catch (e) {
      throw Exception('Failed to get vouchers by owner: ${e.toString()}');
    }
  }

  Future<VoucherTransaction> redeemVoucher(RedemptionParams params) async {
    try {
      final tokenId = BigInt.parse(params.voucherId);
      final amount = BigInt.from(params.amount * 1e18);

      ContractFunction redeemFunction;
      List<dynamic> parameters;

      if (params.amount == 0) {
        // Full redemption
        redeemFunction = _contract.function('redeemVoucher');
        parameters = [tokenId];
      } else {
        // Partial redemption
        redeemFunction = _contract.function('redeemVoucherPartial');
        parameters = [tokenId, amount];
      }

      final result = await _client.sendTransaction(
        _credentials,
        Transaction.callContract(
          contract: _contract,
          function: redeemFunction,
          parameters: parameters,
        ),
        chainId: 31337,
      );

      return VoucherTransaction(
        id: result,
        voucherId: params.voucherId,
        fromAddress: params.merchantAddress,
        toAddress: _fromAddress.hex,
        type: TransactionType.redemption,
        amount: params.amount,
        timestamp: DateTime.now(),
        blockchainTxId: result,
        note: params.note,
      );
    } catch (e) {
      throw Exception('Failed to redeem voucher: ${e.toString()}');
    }
  }

  Future<bool> validateVoucher(String voucherId) async {
    try {
      final isValidFunction = _contract.function('isValid');
      final tokenId = BigInt.parse(voucherId);

      final result = await _client.call(
        contract: _contract,
        function: isValidFunction,
        params: [tokenId],
      );

      return result[0] as bool;
    } catch (e) {
      return false;
    }
  }

  Future<String> generateVoucherQrCode(String voucherId) async {
    // For QR code, we'll include the voucher ID and contract address
    final qrData = {
      'voucherId': voucherId,
      'contractAddress': _contractAddress,
      'chainId': 31337,
      'type': 'voucher_redemption',
    };

    return jsonEncode(qrData);
  }

  // Helper methods
  BigInt _parseTokenIdFromReceipt(TransactionReceipt receipt) {
    // Parse the VoucherCreated event to get the token ID
    for (var log in receipt.logs) {
      if (log.topics?.isNotEmpty == true) {
        // The token ID is typically in the first indexed parameter
        final tokenIdHex = log.topics![1];
        return BigInt.parse(tokenIdHex!.substring(2), radix: 16);
      }
    }
    throw Exception('Token ID not found in transaction receipt');
  }

  VoucherStatus _getVoucherStatus(bool active, double redeemed, double value) {
    if (!active) {
      return VoucherStatus.fullyRedeemed;
    }
    if (redeemed > 0 && redeemed < value) {
      return VoucherStatus.partiallyRedeemed;
    }
    if (redeemed == value) {
      return VoucherStatus.fullyRedeemed;
    }
    return VoucherStatus.created;
  }

  void dispose() {
    _client.dispose();
  }
}
