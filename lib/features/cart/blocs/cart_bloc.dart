import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../models/cart_item.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartEmpty()) {
    on<AddItem>((event, emit) {
      if (state is CartLoaded) {
        final current = (state as CartLoaded).items;
        final idx = current.indexWhere((i) => i.id == event.item.id);
        if (idx >= 0) {
          final copied = List<CartItem>.from(current);
          final existing = copied[idx];
          copied[idx] = existing.copyWith(
            quantity: existing.quantity + event.item.quantity,
          );
          emit(CartLoaded(copied));
        } else {
          emit(CartLoaded([...current, event.item]));
        }
      } else {
        emit(CartLoaded([event.item]));
      }
    });

    on<RemoveItem>((event, emit) {
      if (state is CartLoaded) {
        final items =
            (state as CartLoaded).items.where((i) => i.id != event.id).toList();
        if (items.isEmpty) {
          emit(CartEmpty());
        } else {
          emit(CartLoaded(items));
        }
      }
    });

    on<ClearCart>((event, emit) => emit(CartEmpty()));
  }
}
