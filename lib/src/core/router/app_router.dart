
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../features/auth/presentation/auth_provider.dart';
import '../../../../features/auth/presentation/login_screen.dart';
import '../../../../features/auth/presentation/register_screen.dart';
import '../../../../features/books/presentation/book_list_screen.dart';
import '../../../../features/books/presentation/book_detail_screen.dart';
import '../../../../features/cart/presentation/cart_screen.dart';
import '../../../../features/orders/presentation/order_list_screen.dart';
import '../../../../features/admin/presentation/admin_dashboard_screen.dart';
import '../../../../src/data/models/models.dart';

// Keys
final _rootNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    refreshListenable: ValueNotifier(authState), // Simple refresh trigger
    redirect: (context, state) {
      final isLoggedIn = authState.isAuthenticated;
      final isAuthRoute = state.uri.path == '/login' || state.uri.path == '/register';

      if (!isLoggedIn && !isAuthRoute) {
        return '/login';
      }

      if (isLoggedIn && isAuthRoute) {
        return '/';
      }
      
      // Admin guard
      if (state.uri.path.startsWith('/admin')) {
         if (authState.user?.role != UserRole.admin) {
           return '/';
         }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const BookListScreen(),
        routes: [
          GoRoute(
            path: 'book/:id',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return BookDetailScreen(bookId: id);
            },
          ),
          GoRoute(
            path: 'cart',
            builder: (context, state) => const CartScreen(),
          ),
          GoRoute(
            path: 'orders',
            builder: (context, state) => const OrderListScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboardScreen(),
      ),
    ],
  );
});
