// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_preview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

VendorPreview _$VendorPreviewFromJson(Map<String, dynamic> json) {
  return _VendorPreview.fromJson(json);
}

/// @nodoc
mixin _$VendorPreview {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  double? get rating => throw _privateConstructorUsedError;

  /// Serializes this VendorPreview to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VendorPreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VendorPreviewCopyWith<VendorPreview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VendorPreviewCopyWith<$Res> {
  factory $VendorPreviewCopyWith(
    VendorPreview value,
    $Res Function(VendorPreview) then,
  ) = _$VendorPreviewCopyWithImpl<$Res, VendorPreview>;
  @useResult
  $Res call({String id, String name, String? imageUrl, double? rating});
}

/// @nodoc
class _$VendorPreviewCopyWithImpl<$Res, $Val extends VendorPreview>
    implements $VendorPreviewCopyWith<$Res> {
  _$VendorPreviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VendorPreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? imageUrl = freezed,
    Object? rating = freezed,
  }) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as String,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            imageUrl:
                freezed == imageUrl
                    ? _value.imageUrl
                    : imageUrl // ignore: cast_nullable_to_non_nullable
                        as String?,
            rating:
                freezed == rating
                    ? _value.rating
                    : rating // ignore: cast_nullable_to_non_nullable
                        as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VendorPreviewImplCopyWith<$Res>
    implements $VendorPreviewCopyWith<$Res> {
  factory _$$VendorPreviewImplCopyWith(
    _$VendorPreviewImpl value,
    $Res Function(_$VendorPreviewImpl) then,
  ) = __$$VendorPreviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String? imageUrl, double? rating});
}

/// @nodoc
class __$$VendorPreviewImplCopyWithImpl<$Res>
    extends _$VendorPreviewCopyWithImpl<$Res, _$VendorPreviewImpl>
    implements _$$VendorPreviewImplCopyWith<$Res> {
  __$$VendorPreviewImplCopyWithImpl(
    _$VendorPreviewImpl _value,
    $Res Function(_$VendorPreviewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VendorPreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? imageUrl = freezed,
    Object? rating = freezed,
  }) {
    return _then(
      _$VendorPreviewImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as String,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        imageUrl:
            freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                    as String?,
        rating:
            freezed == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                    as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VendorPreviewImpl implements _VendorPreview {
  const _$VendorPreviewImpl({
    required this.id,
    required this.name,
    this.imageUrl,
    this.rating,
  });

  factory _$VendorPreviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$VendorPreviewImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? imageUrl;
  @override
  final double? rating;

  @override
  String toString() {
    return 'VendorPreview(id: $id, name: $name, imageUrl: $imageUrl, rating: $rating)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VendorPreviewImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.rating, rating) || other.rating == rating));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, imageUrl, rating);

  /// Create a copy of VendorPreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VendorPreviewImplCopyWith<_$VendorPreviewImpl> get copyWith =>
      __$$VendorPreviewImplCopyWithImpl<_$VendorPreviewImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VendorPreviewImplToJson(this);
  }
}

abstract class _VendorPreview implements VendorPreview {
  const factory _VendorPreview({
    required final String id,
    required final String name,
    final String? imageUrl,
    final double? rating,
  }) = _$VendorPreviewImpl;

  factory _VendorPreview.fromJson(Map<String, dynamic> json) =
      _$VendorPreviewImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get imageUrl;
  @override
  double? get rating;

  /// Create a copy of VendorPreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VendorPreviewImplCopyWith<_$VendorPreviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
