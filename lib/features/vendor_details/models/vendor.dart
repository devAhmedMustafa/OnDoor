import 'package:freezed_annotation/freezed_annotation.dart';
import 'menu_item.dart';

part 'vendor.freezed.dart';
part 'vendor.g.dart';

@freezed
class Vendor with _$Vendor {
  const factory Vendor({
    required String id,
    required String name,
    String? coverImage,
    required List<MenuItem> menu,
    double? rating,
  }) = _Vendor;

  factory Vendor.fromJson(Map<String, dynamic> json) => _$VendorFromJson(json);
}
