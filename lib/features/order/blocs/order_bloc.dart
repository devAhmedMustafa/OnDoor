import 'package:flutter_bloc/flutter_bloc.dart';
import 'order_event.dart';
import 'order_state.dart';
import '../models/order.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc() : super(OrderLoading()) {
    on<LoadOrders>((event, emit) async {
      // for demo return empty
      emit(OrderLoaded([]));
    });

    on<PlaceOrder>((event, emit) async {
      // Accept order and append it
      final current =
          state is OrderLoaded
              ? List<Order>.of((state as OrderLoaded).orders)
              : <Order>[];
      current.insert(0, event.order);
      emit(OrderLoaded(current));
    });
  }
}
