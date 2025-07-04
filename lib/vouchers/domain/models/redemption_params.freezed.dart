// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'redemption_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RedemptionParams _$RedemptionParamsFromJson(Map<String, dynamic> json) {
  return _RedemptionParams.fromJson(json);
}

/// @nodoc
mixin _$RedemptionParams {
  String get voucherId => throw _privateConstructorUsedError;
  String get merchantAddress => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this RedemptionParams to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RedemptionParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RedemptionParamsCopyWith<RedemptionParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RedemptionParamsCopyWith<$Res> {
  factory $RedemptionParamsCopyWith(
          RedemptionParams value, $Res Function(RedemptionParams) then) =
      _$RedemptionParamsCopyWithImpl<$Res, RedemptionParams>;
  @useResult
  $Res call(
      {String voucherId, String merchantAddress, double amount, String? note});
}

/// @nodoc
class _$RedemptionParamsCopyWithImpl<$Res, $Val extends RedemptionParams>
    implements $RedemptionParamsCopyWith<$Res> {
  _$RedemptionParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RedemptionParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? voucherId = null,
    Object? merchantAddress = null,
    Object? amount = null,
    Object? note = freezed,
  }) {
    return _then(_value.copyWith(
      voucherId: null == voucherId
          ? _value.voucherId
          : voucherId // ignore: cast_nullable_to_non_nullable
              as String,
      merchantAddress: null == merchantAddress
          ? _value.merchantAddress
          : merchantAddress // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RedemptionParamsImplCopyWith<$Res>
    implements $RedemptionParamsCopyWith<$Res> {
  factory _$$RedemptionParamsImplCopyWith(_$RedemptionParamsImpl value,
          $Res Function(_$RedemptionParamsImpl) then) =
      __$$RedemptionParamsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String voucherId, String merchantAddress, double amount, String? note});
}

/// @nodoc
class __$$RedemptionParamsImplCopyWithImpl<$Res>
    extends _$RedemptionParamsCopyWithImpl<$Res, _$RedemptionParamsImpl>
    implements _$$RedemptionParamsImplCopyWith<$Res> {
  __$$RedemptionParamsImplCopyWithImpl(_$RedemptionParamsImpl _value,
      $Res Function(_$RedemptionParamsImpl) _then)
      : super(_value, _then);

  /// Create a copy of RedemptionParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? voucherId = null,
    Object? merchantAddress = null,
    Object? amount = null,
    Object? note = freezed,
  }) {
    return _then(_$RedemptionParamsImpl(
      voucherId: null == voucherId
          ? _value.voucherId
          : voucherId // ignore: cast_nullable_to_non_nullable
              as String,
      merchantAddress: null == merchantAddress
          ? _value.merchantAddress
          : merchantAddress // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RedemptionParamsImpl implements _RedemptionParams {
  const _$RedemptionParamsImpl(
      {required this.voucherId,
      required this.merchantAddress,
      required this.amount,
      this.note});

  factory _$RedemptionParamsImpl.fromJson(Map<String, dynamic> json) =>
      _$$RedemptionParamsImplFromJson(json);

  @override
  final String voucherId;
  @override
  final String merchantAddress;
  @override
  final double amount;
  @override
  final String? note;

  @override
  String toString() {
    return 'RedemptionParams(voucherId: $voucherId, merchantAddress: $merchantAddress, amount: $amount, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RedemptionParamsImpl &&
            (identical(other.voucherId, voucherId) ||
                other.voucherId == voucherId) &&
            (identical(other.merchantAddress, merchantAddress) ||
                other.merchantAddress == merchantAddress) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, voucherId, merchantAddress, amount, note);

  /// Create a copy of RedemptionParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RedemptionParamsImplCopyWith<_$RedemptionParamsImpl> get copyWith =>
      __$$RedemptionParamsImplCopyWithImpl<_$RedemptionParamsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RedemptionParamsImplToJson(
      this,
    );
  }
}

abstract class _RedemptionParams implements RedemptionParams {
  const factory _RedemptionParams(
      {required final String voucherId,
      required final String merchantAddress,
      required final double amount,
      final String? note}) = _$RedemptionParamsImpl;

  factory _RedemptionParams.fromJson(Map<String, dynamic> json) =
      _$RedemptionParamsImpl.fromJson;

  @override
  String get voucherId;
  @override
  String get merchantAddress;
  @override
  double get amount;
  @override
  String? get note;

  /// Create a copy of RedemptionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RedemptionParamsImplCopyWith<_$RedemptionParamsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
