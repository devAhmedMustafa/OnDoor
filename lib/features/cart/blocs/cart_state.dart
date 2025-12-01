import 'package:equatable/equatable.dart';
import '../models/cart_item.dart';

abstract class CartState extends Equatable {
  const CartState();
  @override
  List<Object?> get props => [];
}

class CartEmpty extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;
  const CartLoaded(this.items);
  double get total =>
      items.fold(0, (t, item) => t + item.price * item.quantity);
  int get count => items.fold(0, (c, it) => c + it.quantity);
  @override
  List<Object?> get props => [items];
}
