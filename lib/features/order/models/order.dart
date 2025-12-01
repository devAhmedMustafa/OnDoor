import 'package:freezed_annotation/freezed_annotation.dart';
import '../../cart/models/cart_item.dart';

part 'order.freezed.dart';
part 'order.g.dart';

@freezed
class Order with _$Order {
  const factory Order({
    required String id,
    required String vendorId,
    required List<CartItem> items,
    required double total,
    required String status,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}
