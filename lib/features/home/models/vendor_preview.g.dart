// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_preview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VendorPreviewImpl _$$VendorPreviewImplFromJson(Map<String, dynamic> json) =>
    _$VendorPreviewImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$VendorPreviewImplToJson(_$VendorPreviewImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'imageUrl': instance.imageUrl,
      'rating': instance.rating,
    };
