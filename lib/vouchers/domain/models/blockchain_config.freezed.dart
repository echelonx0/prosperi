// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blockchain_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BlockchainConfig _$BlockchainConfigFromJson(Map<String, dynamic> json) {
  return _BlockchainConfig.fromJson(json);
}

/// @nodoc
mixin _$BlockchainConfig {
  BlockchainType get type => throw _privateConstructorUsedError;
  String get nodeUrl => throw _privateConstructorUsedError;
  int get chainId => throw _privateConstructorUsedError;
  Map<String, dynamic>? get additionalConfig =>
      throw _privateConstructorUsedError;

  /// Serializes this BlockchainConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BlockchainConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BlockchainConfigCopyWith<BlockchainConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BlockchainConfigCopyWith<$Res> {
  factory $BlockchainConfigCopyWith(
          BlockchainConfig value, $Res Function(BlockchainConfig) then) =
      _$BlockchainConfigCopyWithImpl<$Res, BlockchainConfig>;
  @useResult
  $Res call(
      {BlockchainType type,
      String nodeUrl,
      int chainId,
      Map<String, dynamic>? additionalConfig});
}

/// @nodoc
class _$BlockchainConfigCopyWithImpl<$Res, $Val extends BlockchainConfig>
    implements $BlockchainConfigCopyWith<$Res> {
  _$BlockchainConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BlockchainConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? nodeUrl = null,
    Object? chainId = null,
    Object? additionalConfig = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as BlockchainType,
      nodeUrl: null == nodeUrl
          ? _value.nodeUrl
          : nodeUrl // ignore: cast_nullable_to_non_nullable
              as String,
      chainId: null == chainId
          ? _value.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int,
      additionalConfig: freezed == additionalConfig
          ? _value.additionalConfig
          : additionalConfig // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BlockchainConfigImplCopyWith<$Res>
    implements $BlockchainConfigCopyWith<$Res> {
  factory _$$BlockchainConfigImplCopyWith(_$BlockchainConfigImpl value,
          $Res Function(_$BlockchainConfigImpl) then) =
      __$$BlockchainConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {BlockchainType type,
      String nodeUrl,
      int chainId,
      Map<String, dynamic>? additionalConfig});
}

/// @nodoc
class __$$BlockchainConfigImplCopyWithImpl<$Res>
    extends _$BlockchainConfigCopyWithImpl<$Res, _$BlockchainConfigImpl>
    implements _$$BlockchainConfigImplCopyWith<$Res> {
  __$$BlockchainConfigImplCopyWithImpl(_$BlockchainConfigImpl _value,
      $Res Function(_$BlockchainConfigImpl) _then)
      : super(_value, _then);

  /// Create a copy of BlockchainConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? nodeUrl = null,
    Object? chainId = null,
    Object? additionalConfig = freezed,
  }) {
    return _then(_$BlockchainConfigImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as BlockchainType,
      nodeUrl: null == nodeUrl
          ? _value.nodeUrl
          : nodeUrl // ignore: cast_nullable_to_non_nullable
              as String,
      chainId: null == chainId
          ? _value.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int,
      additionalConfig: freezed == additionalConfig
          ? _value._additionalConfig
          : additionalConfig // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BlockchainConfigImpl implements _BlockchainConfig {
  const _$BlockchainConfigImpl(
      {required this.type,
      required this.nodeUrl,
      required this.chainId,
      final Map<String, dynamic>? additionalConfig})
      : _additionalConfig = additionalConfig;

  factory _$BlockchainConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$BlockchainConfigImplFromJson(json);

  @override
  final BlockchainType type;
  @override
  final String nodeUrl;
  @override
  final int chainId;
  final Map<String, dynamic>? _additionalConfig;
  @override
  Map<String, dynamic>? get additionalConfig {
    final value = _additionalConfig;
    if (value == null) return null;
    if (_additionalConfig is EqualUnmodifiableMapView) return _additionalConfig;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'BlockchainConfig(type: $type, nodeUrl: $nodeUrl, chainId: $chainId, additionalConfig: $additionalConfig)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BlockchainConfigImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.nodeUrl, nodeUrl) || other.nodeUrl == nodeUrl) &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            const DeepCollectionEquality()
                .equals(other._additionalConfig, _additionalConfig));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, nodeUrl, chainId,
      const DeepCollectionEquality().hash(_additionalConfig));

  /// Create a copy of BlockchainConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BlockchainConfigImplCopyWith<_$BlockchainConfigImpl> get copyWith =>
      __$$BlockchainConfigImplCopyWithImpl<_$BlockchainConfigImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BlockchainConfigImplToJson(
      this,
    );
  }
}

abstract class _BlockchainConfig implements BlockchainConfig {
  const factory _BlockchainConfig(
      {required final BlockchainType type,
      required final String nodeUrl,
      required final int chainId,
      final Map<String, dynamic>? additionalConfig}) = _$BlockchainConfigImpl;

  factory _BlockchainConfig.fromJson(Map<String, dynamic> json) =
      _$BlockchainConfigImpl.fromJson;

  @override
  BlockchainType get type;
  @override
  String get nodeUrl;
  @override
  int get chainId;
  @override
  Map<String, dynamic>? get additionalConfig;

  /// Create a copy of BlockchainConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BlockchainConfigImplCopyWith<_$BlockchainConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
