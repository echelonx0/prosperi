// lib/features/vouchers/core/failure.dart
abstract class Failure {
  final String message;

  Failure(this.message);
}

class BlockchainFailure extends Failure {
  BlockchainFailure(String message) : super(message);
}

class NetworkFailure extends Failure {
  NetworkFailure(String message) : super(message);
}

class InvalidOperationFailure extends Failure {
  InvalidOperationFailure(String message) : super(message);
}
