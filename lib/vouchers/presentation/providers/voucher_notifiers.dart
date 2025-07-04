// lib/features/vouchers/presentation/providers/voucher_notifiers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/failure.dart';
import '../../domain/models/voucher.dart';
import '../../domain/models/voucher_creation_params.dart';
import '../../domain/models/redemption_params.dart';

import '../../domain/models/voucher_transaction.dart';
import '../../domain/voucher_service.dart';
import 'voucher_providers.dart';

// Create Voucher operation state
class CreateVoucherState {
  final bool isLoading;
  final Failure? failure;
  final Voucher? voucher;

  CreateVoucherState({
    this.isLoading = false,
    this.failure,
    this.voucher,
  });

  CreateVoucherState copyWith({
    bool? isLoading,
    Failure? failure,
    Voucher? voucher,
  }) {
    return CreateVoucherState(
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
      voucher: voucher ?? this.voucher,
    );
  }
}

class CreateVoucherNotifier extends StateNotifier<CreateVoucherState> {
  final VoucherService _voucherService;

  CreateVoucherNotifier(this._voucherService) : super(CreateVoucherState());

  Future<void> createVoucher(VoucherCreationParams params) async {
    state = state.copyWith(isLoading: true, failure: null);

    final result = await _voucherService.createVoucher(params);

    result.fold(
      (failure) => state = state.copyWith(isLoading: false, failure: failure),
      (voucher) => state = state.copyWith(isLoading: false, voucher: voucher),
    );
  }
}

final createVoucherProvider = StateNotifierProvider.autoDispose<
    CreateVoucherNotifier, CreateVoucherState>((ref) {
  final voucherService = ref.watch(voucherServiceProvider);
  return CreateVoucherNotifier(voucherService);
});

// Purchase Voucher operation state
class PurchaseVoucherState {
  final bool isLoading;
  final Failure? failure;
  final VoucherTransaction? transaction;

  PurchaseVoucherState({
    this.isLoading = false,
    this.failure,
    this.transaction,
  });

  PurchaseVoucherState copyWith({
    bool? isLoading,
    Failure? failure,
    VoucherTransaction? transaction,
  }) {
    return PurchaseVoucherState(
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
      transaction: transaction ?? this.transaction,
    );
  }
}

class PurchaseVoucherNotifier extends StateNotifier<PurchaseVoucherState> {
  final VoucherService _voucherService;

  PurchaseVoucherNotifier(this._voucherService) : super(PurchaseVoucherState());

  Future<void> purchaseVoucher(String voucherId, String buyerAddress) async {
    state = state.copyWith(isLoading: true, failure: null);

    final result =
        await _voucherService.purchaseVoucher(voucherId, buyerAddress);

    result.fold(
      (failure) => state = state.copyWith(isLoading: false, failure: failure),
      (transaction) =>
          state = state.copyWith(isLoading: false, transaction: transaction),
    );
  }
}

final purchaseVoucherProvider = StateNotifierProvider.autoDispose<
    PurchaseVoucherNotifier, PurchaseVoucherState>((ref) {
  final voucherService = ref.watch(voucherServiceProvider);
  return PurchaseVoucherNotifier(voucherService);
});

// Transfer Voucher operation state
class TransferVoucherState {
  final bool isLoading;
  final Failure? failure;
  final VoucherTransaction? transaction;

  TransferVoucherState({
    this.isLoading = false,
    this.failure,
    this.transaction,
  });

  TransferVoucherState copyWith({
    bool? isLoading,
    Failure? failure,
    VoucherTransaction? transaction,
  }) {
    return TransferVoucherState(
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
      transaction: transaction ?? this.transaction,
    );
  }
}

class TransferVoucherNotifier extends StateNotifier<TransferVoucherState> {
  final VoucherService _voucherService;

  TransferVoucherNotifier(this._voucherService) : super(TransferVoucherState());

  Future<void> transferVoucher(String voucherId, String toAddress) async {
    state = state.copyWith(isLoading: true, failure: null);

    final result = await _voucherService.transferVoucher(voucherId, toAddress);

    result.fold(
      (failure) => state = state.copyWith(isLoading: false, failure: failure),
      (transaction) =>
          state = state.copyWith(isLoading: false, transaction: transaction),
    );
  }
}

final transferVoucherProvider = StateNotifierProvider.autoDispose<
    TransferVoucherNotifier, TransferVoucherState>((ref) {
  final voucherService = ref.watch(voucherServiceProvider);
  return TransferVoucherNotifier(voucherService);
});

// Redeem Voucher operation state
class RedeemVoucherState {
  final bool isLoading;
  final Failure? failure;
  final VoucherTransaction? transaction;

  RedeemVoucherState({
    this.isLoading = false,
    this.failure,
    this.transaction,
  });

  RedeemVoucherState copyWith({
    bool? isLoading,
    Failure? failure,
    VoucherTransaction? transaction,
  }) {
    return RedeemVoucherState(
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
      transaction: transaction ?? this.transaction,
    );
  }
}

class RedeemVoucherNotifier extends StateNotifier<RedeemVoucherState> {
  final VoucherService _voucherService;

  RedeemVoucherNotifier(this._voucherService) : super(RedeemVoucherState());

  Future<void> redeemVoucher(RedemptionParams params) async {
    state = state.copyWith(isLoading: true, failure: null);

    final result = await _voucherService.redeemVoucher(params);

    result.fold(
      (failure) => state = state.copyWith(isLoading: false, failure: failure),
      (transaction) =>
          state = state.copyWith(isLoading: false, transaction: transaction),
    );
  }
}

final redeemVoucherProvider = StateNotifierProvider.autoDispose<
    RedeemVoucherNotifier, RedeemVoucherState>((ref) {
  final voucherService = ref.watch(voucherServiceProvider);
  return RedeemVoucherNotifier(voucherService);
});
