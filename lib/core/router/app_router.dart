import 'package:go_router/go_router.dart';
import '../../features/vendor_details/views/vendor_details_screen.dart';
import '../../features/home/views/home_screen.dart';
import '../../features/auth/views/login_screen.dart';
import '../../features/cart/views/cart_screen.dart';
import '../../features/order/views/orders_screen.dart';

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/cart', builder: (context, state) => const CartScreen()),
      GoRoute(
        path: '/orders',
        builder: (context, state) => const OrdersScreen(),
      ),
      GoRoute(
        path: '/vendor/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return VendorDetailsScreen(vendorId: id);
        },
      ),
    ],
  );
}
