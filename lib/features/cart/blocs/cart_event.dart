import 'package:equatable/equatable.dart';
import '../models/cart_item.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object?> get props => [];
}

class AddItem extends CartEvent {
  final CartItem item;
  const AddItem(this.item);
  @override
  List<Object?> get props => [item];
}

class RemoveItem extends CartEvent {
  final String id;
  const RemoveItem(this.id);
  @override
  List<Object?> get props => [id];
}

class ClearCart extends CartEvent {}
