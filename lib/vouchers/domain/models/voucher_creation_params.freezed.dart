// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voucher_creation_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

VoucherCreationParams _$VoucherCreationParamsFromJson(
    Map<String, dynamic> json) {
  return _VoucherCreationParams.fromJson(json);
}

/// @nodoc
mixin _$VoucherCreationParams {
  double get value => throw _privateConstructorUsedError;
  DateTime get expiryDate => throw _privateConstructorUsedError;
  String get issuerAddress => throw _privateConstructorUsedError;
  String? get merchantName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;

  /// Serializes this VoucherCreationParams to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VoucherCreationParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VoucherCreationParamsCopyWith<VoucherCreationParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VoucherCreationParamsCopyWith<$Res> {
  factory $VoucherCreationParamsCopyWith(VoucherCreationParams value,
          $Res Function(VoucherCreationParams) then) =
      _$VoucherCreationParamsCopyWithImpl<$Res, VoucherCreationParams>;
  @useResult
  $Res call(
      {double value,
      DateTime expiryDate,
      String issuerAddress,
      String? merchantName,
      String? description,
      String? imageUrl});
}

/// @nodoc
class _$VoucherCreationParamsCopyWithImpl<$Res,
        $Val extends VoucherCreationParams>
    implements $VoucherCreationParamsCopyWith<$Res> {
  _$VoucherCreationParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VoucherCreationParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? expiryDate = null,
    Object? issuerAddress = null,
    Object? merchantName = freezed,
    Object? description = freezed,
    Object? imageUrl = freezed,
  }) {
    return _then(_value.copyWith(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      expiryDate: null == expiryDate
          ? _value.expiryDate
          : expiryDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      issuerAddress: null == issuerAddress
          ? _value.issuerAddress
          : issuerAddress // ignore: cast_nullable_to_non_nullable
              as String,
      merchantName: freezed == merchantName
          ? _value.merchantName
          : merchantName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VoucherCreationParamsImplCopyWith<$Res>
    implements $VoucherCreationParamsCopyWith<$Res> {
  factory _$$VoucherCreationParamsImplCopyWith(
          _$VoucherCreationParamsImpl value,
          $Res Function(_$VoucherCreationParamsImpl) then) =
      __$$VoucherCreationParamsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double value,
      DateTime expiryDate,
      String issuerAddress,
      String? merchantName,
      String? description,
      String? imageUrl});
}

/// @nodoc
class __$$VoucherCreationParamsImplCopyWithImpl<$Res>
    extends _$VoucherCreationParamsCopyWithImpl<$Res,
        _$VoucherCreationParamsImpl>
    implements _$$VoucherCreationParamsImplCopyWith<$Res> {
  __$$VoucherCreationParamsImplCopyWithImpl(_$VoucherCreationParamsImpl _value,
      $Res Function(_$VoucherCreationParamsImpl) _then)
      : super(_value, _then);

  /// Create a copy of VoucherCreationParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? expiryDate = null,
    Object? issuerAddress = null,
    Object? merchantName = freezed,
    Object? description = freezed,
    Object? imageUrl = freezed,
  }) {
    return _then(_$VoucherCreationParamsImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      expiryDate: null == expiryDate
          ? _value.expiryDate
          : expiryDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      issuerAddress: null == issuerAddress
          ? _value.issuerAddress
          : issuerAddress // ignore: cast_nullable_to_non_nullable
              as String,
      merchantName: freezed == merchantName
          ? _value.merchantName
          : merchantName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VoucherCreationParamsImpl
    with DiagnosticableTreeMixin
    implements _VoucherCreationParams {
  const _$VoucherCreationParamsImpl(
      {required this.value,
      required this.expiryDate,
      required this.issuerAddress,
      this.merchantName,
      this.description,
      this.imageUrl});

  factory _$VoucherCreationParamsImpl.fromJson(Map<String, dynamic> json) =>
      _$$VoucherCreationParamsImplFromJson(json);

  @override
  final double value;
  @override
  final DateTime expiryDate;
  @override
  final String issuerAddress;
  @override
  final String? merchantName;
  @override
  final String? description;
  @override
  final String? imageUrl;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'VoucherCreationParams(value: $value, expiryDate: $expiryDate, issuerAddress: $issuerAddress, merchantName: $merchantName, description: $description, imageUrl: $imageUrl)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'VoucherCreationParams'))
      ..add(DiagnosticsProperty('value', value))
      ..add(DiagnosticsProperty('expiryDate', expiryDate))
      ..add(DiagnosticsProperty('issuerAddress', issuerAddress))
      ..add(DiagnosticsProperty('merchantName', merchantName))
      ..add(DiagnosticsProperty('description', description))
      ..add(DiagnosticsProperty('imageUrl', imageUrl));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VoucherCreationParamsImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.issuerAddress, issuerAddress) ||
                other.issuerAddress == issuerAddress) &&
            (identical(other.merchantName, merchantName) ||
                other.merchantName == merchantName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, expiryDate, issuerAddress,
      merchantName, description, imageUrl);

  /// Create a copy of VoucherCreationParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VoucherCreationParamsImplCopyWith<_$VoucherCreationParamsImpl>
      get copyWith => __$$VoucherCreationParamsImplCopyWithImpl<
          _$VoucherCreationParamsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VoucherCreationParamsImplToJson(
      this,
    );
  }
}

abstract class _VoucherCreationParams implements VoucherCreationParams {
  const factory _VoucherCreationParams(
      {required final double value,
      required final DateTime expiryDate,
      required final String issuerAddress,
      final String? merchantName,
      final String? description,
      final String? imageUrl}) = _$VoucherCreationParamsImpl;

  factory _VoucherCreationParams.fromJson(Map<String, dynamic> json) =
      _$VoucherCreationParamsImpl.fromJson;

  @override
  double get value;
  @override
  DateTime get expiryDate;
  @override
  String get issuerAddress;
  @override
  String? get merchantName;
  @override
  String? get description;
  @override
  String? get imageUrl;

  /// Create a copy of VoucherCreationParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VoucherCreationParamsImplCopyWith<_$VoucherCreationParamsImpl>
      get copyWith => throw _privateConstructorUsedError;
}
