import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/order_bloc.dart';
import '../blocs/order_event.dart';
import '../blocs/order_state.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});
  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  late OrderBloc _bloc;
  @override
  void initState() {
    super.initState();
    _bloc = OrderBloc();
    _bloc.add(LoadOrders());
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Orders')),
        body: BlocBuilder<OrderBloc, OrderState>(
          builder: (context, state) {
            if (state is OrderLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is OrderError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            if (state is OrderLoaded) {
              if (state.orders.isEmpty) {
                return const Center(child: Text('No orders'));
              }
              return ListView.builder(
                itemCount: state.orders.length,
                itemBuilder:
                    (context, i) => ListTile(
                      title: Text('Order ${state.orders[i].id}'),
                      subtitle: Text(state.orders[i].status),
                    ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
