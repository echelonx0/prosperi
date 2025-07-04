// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voucher_transaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

VoucherTransaction _$VoucherTransactionFromJson(Map<String, dynamic> json) {
  return _VoucherTransaction.fromJson(json);
}

/// @nodoc
mixin _$VoucherTransaction {
  String get id => throw _privateConstructorUsedError;
  String get voucherId => throw _privateConstructorUsedError;
  String get fromAddress => throw _privateConstructorUsedError;
  String get toAddress => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String get blockchainTxId => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this VoucherTransaction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VoucherTransaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VoucherTransactionCopyWith<VoucherTransaction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VoucherTransactionCopyWith<$Res> {
  factory $VoucherTransactionCopyWith(
          VoucherTransaction value, $Res Function(VoucherTransaction) then) =
      _$VoucherTransactionCopyWithImpl<$Res, VoucherTransaction>;
  @useResult
  $Res call(
      {String id,
      String voucherId,
      String fromAddress,
      String toAddress,
      TransactionType type,
      double amount,
      DateTime timestamp,
      String blockchainTxId,
      String? note});
}

/// @nodoc
class _$VoucherTransactionCopyWithImpl<$Res, $Val extends VoucherTransaction>
    implements $VoucherTransactionCopyWith<$Res> {
  _$VoucherTransactionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VoucherTransaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? voucherId = null,
    Object? fromAddress = null,
    Object? toAddress = null,
    Object? type = null,
    Object? amount = null,
    Object? timestamp = null,
    Object? blockchainTxId = null,
    Object? note = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      voucherId: null == voucherId
          ? _value.voucherId
          : voucherId // ignore: cast_nullable_to_non_nullable
              as String,
      fromAddress: null == fromAddress
          ? _value.fromAddress
          : fromAddress // ignore: cast_nullable_to_non_nullable
              as String,
      toAddress: null == toAddress
          ? _value.toAddress
          : toAddress // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TransactionType,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      blockchainTxId: null == blockchainTxId
          ? _value.blockchainTxId
          : blockchainTxId // ignore: cast_nullable_to_non_nullable
              as String,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VoucherTransactionImplCopyWith<$Res>
    implements $VoucherTransactionCopyWith<$Res> {
  factory _$$VoucherTransactionImplCopyWith(_$VoucherTransactionImpl value,
          $Res Function(_$VoucherTransactionImpl) then) =
      __$$VoucherTransactionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String voucherId,
      String fromAddress,
      String toAddress,
      TransactionType type,
      double amount,
      DateTime timestamp,
      String blockchainTxId,
      String? note});
}

/// @nodoc
class __$$VoucherTransactionImplCopyWithImpl<$Res>
    extends _$VoucherTransactionCopyWithImpl<$Res, _$VoucherTransactionImpl>
    implements _$$VoucherTransactionImplCopyWith<$Res> {
  __$$VoucherTransactionImplCopyWithImpl(_$VoucherTransactionImpl _value,
      $Res Function(_$VoucherTransactionImpl) _then)
      : super(_value, _then);

  /// Create a copy of VoucherTransaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? voucherId = null,
    Object? fromAddress = null,
    Object? toAddress = null,
    Object? type = null,
    Object? amount = null,
    Object? timestamp = null,
    Object? blockchainTxId = null,
    Object? note = freezed,
  }) {
    return _then(_$VoucherTransactionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      voucherId: null == voucherId
          ? _value.voucherId
          : voucherId // ignore: cast_nullable_to_non_nullable
              as String,
      fromAddress: null == fromAddress
          ? _value.fromAddress
          : fromAddress // ignore: cast_nullable_to_non_nullable
              as String,
      toAddress: null == toAddress
          ? _value.toAddress
          : toAddress // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TransactionType,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      blockchainTxId: null == blockchainTxId
          ? _value.blockchainTxId
          : blockchainTxId // ignore: cast_nullable_to_non_nullable
              as String,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VoucherTransactionImpl
    with DiagnosticableTreeMixin
    implements _VoucherTransaction {
  const _$VoucherTransactionImpl(
      {required this.id,
      required this.voucherId,
      required this.fromAddress,
      required this.toAddress,
      required this.type,
      required this.amount,
      required this.timestamp,
      required this.blockchainTxId,
      this.note});

  factory _$VoucherTransactionImpl.fromJson(Map<String, dynamic> json) =>
      _$$VoucherTransactionImplFromJson(json);

  @override
  final String id;
  @override
  final String voucherId;
  @override
  final String fromAddress;
  @override
  final String toAddress;
  @override
  final TransactionType type;
  @override
  final double amount;
  @override
  final DateTime timestamp;
  @override
  final String blockchainTxId;
  @override
  final String? note;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'VoucherTransaction(id: $id, voucherId: $voucherId, fromAddress: $fromAddress, toAddress: $toAddress, type: $type, amount: $amount, timestamp: $timestamp, blockchainTxId: $blockchainTxId, note: $note)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'VoucherTransaction'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('voucherId', voucherId))
      ..add(DiagnosticsProperty('fromAddress', fromAddress))
      ..add(DiagnosticsProperty('toAddress', toAddress))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('amount', amount))
      ..add(DiagnosticsProperty('timestamp', timestamp))
      ..add(DiagnosticsProperty('blockchainTxId', blockchainTxId))
      ..add(DiagnosticsProperty('note', note));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VoucherTransactionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.voucherId, voucherId) ||
                other.voucherId == voucherId) &&
            (identical(other.fromAddress, fromAddress) ||
                other.fromAddress == fromAddress) &&
            (identical(other.toAddress, toAddress) ||
                other.toAddress == toAddress) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.blockchainTxId, blockchainTxId) ||
                other.blockchainTxId == blockchainTxId) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, voucherId, fromAddress,
      toAddress, type, amount, timestamp, blockchainTxId, note);

  /// Create a copy of VoucherTransaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VoucherTransactionImplCopyWith<_$VoucherTransactionImpl> get copyWith =>
      __$$VoucherTransactionImplCopyWithImpl<_$VoucherTransactionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VoucherTransactionImplToJson(
      this,
    );
  }
}

abstract class _VoucherTransaction implements VoucherTransaction {
  const factory _VoucherTransaction(
      {required final String id,
      required final String voucherId,
      required final String fromAddress,
      required final String toAddress,
      required final TransactionType type,
      required final double amount,
      required final DateTime timestamp,
      required final String blockchainTxId,
      final String? note}) = _$VoucherTransactionImpl;

  factory _VoucherTransaction.fromJson(Map<String, dynamic> json) =
      _$VoucherTransactionImpl.fromJson;

  @override
  String get id;
  @override
  String get voucherId;
  @override
  String get fromAddress;
  @override
  String get toAddress;
  @override
  TransactionType get type;
  @override
  double get amount;
  @override
  DateTime get timestamp;
  @override
  String get blockchainTxId;
  @override
  String? get note;

  /// Create a copy of VoucherTransaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VoucherTransactionImplCopyWith<_$VoucherTransactionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
