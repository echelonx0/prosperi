// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CryptoBalance _$CryptoBalanceFromJson(Map<String, dynamic> json) {
  return _CryptoBalance.fromJson(json);
}

/// @nodoc
mixin _$CryptoBalance {
  CryptoType get type => throw _privateConstructorUsedError;
  double get balance => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;

  /// Serializes this CryptoBalance to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CryptoBalance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CryptoBalanceCopyWith<CryptoBalance> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CryptoBalanceCopyWith<$Res> {
  factory $CryptoBalanceCopyWith(
          CryptoBalance value, $Res Function(CryptoBalance) then) =
      _$CryptoBalanceCopyWithImpl<$Res, CryptoBalance>;
  @useResult
  $Res call({CryptoType type, double balance, String address});
}

/// @nodoc
class _$CryptoBalanceCopyWithImpl<$Res, $Val extends CryptoBalance>
    implements $CryptoBalanceCopyWith<$Res> {
  _$CryptoBalanceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CryptoBalance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? balance = null,
    Object? address = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as CryptoType,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as double,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CryptoBalanceImplCopyWith<$Res>
    implements $CryptoBalanceCopyWith<$Res> {
  factory _$$CryptoBalanceImplCopyWith(
          _$CryptoBalanceImpl value, $Res Function(_$CryptoBalanceImpl) then) =
      __$$CryptoBalanceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CryptoType type, double balance, String address});
}

/// @nodoc
class __$$CryptoBalanceImplCopyWithImpl<$Res>
    extends _$CryptoBalanceCopyWithImpl<$Res, _$CryptoBalanceImpl>
    implements _$$CryptoBalanceImplCopyWith<$Res> {
  __$$CryptoBalanceImplCopyWithImpl(
      _$CryptoBalanceImpl _value, $Res Function(_$CryptoBalanceImpl) _then)
      : super(_value, _then);

  /// Create a copy of CryptoBalance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? balance = null,
    Object? address = null,
  }) {
    return _then(_$CryptoBalanceImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as CryptoType,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as double,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CryptoBalanceImpl
    with DiagnosticableTreeMixin
    implements _CryptoBalance {
  const _$CryptoBalanceImpl(
      {required this.type, required this.balance, required this.address});

  factory _$CryptoBalanceImpl.fromJson(Map<String, dynamic> json) =>
      _$$CryptoBalanceImplFromJson(json);

  @override
  final CryptoType type;
  @override
  final double balance;
  @override
  final String address;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CryptoBalance(type: $type, balance: $balance, address: $address)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CryptoBalance'))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('balance', balance))
      ..add(DiagnosticsProperty('address', address));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CryptoBalanceImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, balance, address);

  /// Create a copy of CryptoBalance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CryptoBalanceImplCopyWith<_$CryptoBalanceImpl> get copyWith =>
      __$$CryptoBalanceImplCopyWithImpl<_$CryptoBalanceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CryptoBalanceImplToJson(
      this,
    );
  }
}

abstract class _CryptoBalance implements CryptoBalance {
  const factory _CryptoBalance(
      {required final CryptoType type,
      required final double balance,
      required final String address}) = _$CryptoBalanceImpl;

  factory _CryptoBalance.fromJson(Map<String, dynamic> json) =
      _$CryptoBalanceImpl.fromJson;

  @override
  CryptoType get type;
  @override
  double get balance;
  @override
  String get address;

  /// Create a copy of CryptoBalance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CryptoBalanceImplCopyWith<_$CryptoBalanceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Wallet _$WalletFromJson(Map<String, dynamic> json) {
  return _Wallet.fromJson(json);
}

/// @nodoc
mixin _$Wallet {
  String get id => throw _privateConstructorUsedError;
  String get ownerId => throw _privateConstructorUsedError;
  List<CryptoBalance> get cryptoBalances => throw _privateConstructorUsedError;
  String get seedPhrase => throw _privateConstructorUsedError;
  bool get isBackedUp => throw _privateConstructorUsedError;

  /// Serializes this Wallet to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Wallet
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletCopyWith<Wallet> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletCopyWith<$Res> {
  factory $WalletCopyWith(Wallet value, $Res Function(Wallet) then) =
      _$WalletCopyWithImpl<$Res, Wallet>;
  @useResult
  $Res call(
      {String id,
      String ownerId,
      List<CryptoBalance> cryptoBalances,
      String seedPhrase,
      bool isBackedUp});
}

/// @nodoc
class _$WalletCopyWithImpl<$Res, $Val extends Wallet>
    implements $WalletCopyWith<$Res> {
  _$WalletCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Wallet
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? cryptoBalances = null,
    Object? seedPhrase = null,
    Object? isBackedUp = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      cryptoBalances: null == cryptoBalances
          ? _value.cryptoBalances
          : cryptoBalances // ignore: cast_nullable_to_non_nullable
              as List<CryptoBalance>,
      seedPhrase: null == seedPhrase
          ? _value.seedPhrase
          : seedPhrase // ignore: cast_nullable_to_non_nullable
              as String,
      isBackedUp: null == isBackedUp
          ? _value.isBackedUp
          : isBackedUp // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WalletImplCopyWith<$Res> implements $WalletCopyWith<$Res> {
  factory _$$WalletImplCopyWith(
          _$WalletImpl value, $Res Function(_$WalletImpl) then) =
      __$$WalletImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String ownerId,
      List<CryptoBalance> cryptoBalances,
      String seedPhrase,
      bool isBackedUp});
}

/// @nodoc
class __$$WalletImplCopyWithImpl<$Res>
    extends _$WalletCopyWithImpl<$Res, _$WalletImpl>
    implements _$$WalletImplCopyWith<$Res> {
  __$$WalletImplCopyWithImpl(
      _$WalletImpl _value, $Res Function(_$WalletImpl) _then)
      : super(_value, _then);

  /// Create a copy of Wallet
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? cryptoBalances = null,
    Object? seedPhrase = null,
    Object? isBackedUp = null,
  }) {
    return _then(_$WalletImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      cryptoBalances: null == cryptoBalances
          ? _value._cryptoBalances
          : cryptoBalances // ignore: cast_nullable_to_non_nullable
              as List<CryptoBalance>,
      seedPhrase: null == seedPhrase
          ? _value.seedPhrase
          : seedPhrase // ignore: cast_nullable_to_non_nullable
              as String,
      isBackedUp: null == isBackedUp
          ? _value.isBackedUp
          : isBackedUp // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletImpl with DiagnosticableTreeMixin implements _Wallet {
  const _$WalletImpl(
      {required this.id,
      required this.ownerId,
      required final List<CryptoBalance> cryptoBalances,
      required this.seedPhrase,
      required this.isBackedUp})
      : _cryptoBalances = cryptoBalances;

  factory _$WalletImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletImplFromJson(json);

  @override
  final String id;
  @override
  final String ownerId;
  final List<CryptoBalance> _cryptoBalances;
  @override
  List<CryptoBalance> get cryptoBalances {
    if (_cryptoBalances is EqualUnmodifiableListView) return _cryptoBalances;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cryptoBalances);
  }

  @override
  final String seedPhrase;
  @override
  final bool isBackedUp;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'Wallet(id: $id, ownerId: $ownerId, cryptoBalances: $cryptoBalances, seedPhrase: $seedPhrase, isBackedUp: $isBackedUp)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'Wallet'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('ownerId', ownerId))
      ..add(DiagnosticsProperty('cryptoBalances', cryptoBalances))
      ..add(DiagnosticsProperty('seedPhrase', seedPhrase))
      ..add(DiagnosticsProperty('isBackedUp', isBackedUp));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            const DeepCollectionEquality()
                .equals(other._cryptoBalances, _cryptoBalances) &&
            (identical(other.seedPhrase, seedPhrase) ||
                other.seedPhrase == seedPhrase) &&
            (identical(other.isBackedUp, isBackedUp) ||
                other.isBackedUp == isBackedUp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      ownerId,
      const DeepCollectionEquality().hash(_cryptoBalances),
      seedPhrase,
      isBackedUp);

  /// Create a copy of Wallet
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletImplCopyWith<_$WalletImpl> get copyWith =>
      __$$WalletImplCopyWithImpl<_$WalletImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletImplToJson(
      this,
    );
  }
}

abstract class _Wallet implements Wallet {
  const factory _Wallet(
      {required final String id,
      required final String ownerId,
      required final List<CryptoBalance> cryptoBalances,
      required final String seedPhrase,
      required final bool isBackedUp}) = _$WalletImpl;

  factory _Wallet.fromJson(Map<String, dynamic> json) = _$WalletImpl.fromJson;

  @override
  String get id;
  @override
  String get ownerId;
  @override
  List<CryptoBalance> get cryptoBalances;
  @override
  String get seedPhrase;
  @override
  bool get isBackedUp;

  /// Create a copy of Wallet
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletImplCopyWith<_$WalletImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
