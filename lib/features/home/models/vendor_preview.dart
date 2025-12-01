import 'package:freezed_annotation/freezed_annotation.dart';

part 'vendor_preview.freezed.dart';
part 'vendor_preview.g.dart';

@freezed
class VendorPreview with _$VendorPreview {
  const factory VendorPreview({
    required String id,
    required String name,
    String? imageUrl,
    double? rating,
  }) = _VendorPreview;

  factory VendorPreview.fromJson(Map<String, dynamic> json) =>
      _$VendorPreviewFromJson(json);
}
