import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:marlow/config.dart';
import 'package:marlow/theme.dart';
import 'package:marlow/screens/home_screen.dart';
import 'package:marlow/screens/login_screen.dart';
import 'package:marlow/screens/menu_screen.dart';
import 'package:marlow/screens/orders_screen.dart';
import 'package:marlow/screens/profile_screen.dart';
import 'package:marlow/screens/reserve_screen.dart';
import 'package:marlow/screens/shell.dart';

class MarlowApp extends ConsumerWidget {
  const MarlowApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Marlow',
      debugShowCheckedModeBanner: false,
      theme: marlowTheme(),
      routerConfig: ref.watch(routerProvider),
    );
  }
}

class AuthRefresh extends ChangeNotifier {
  AuthRefresh() {
    if (supabaseConfigured) {
      Supabase.instance.client.auth.onAuthStateChange.listen((_) => notifyListeners());
    }
  }

  bool get signedIn =>
      supabaseConfigured && Supabase.instance.client.auth.currentUser != null;
}

final authRefreshProvider = ChangeNotifierProvider((ref) => AuthRefresh());

final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.read(authRefreshProvider);
  return GoRouter(
    initialLocation: '/home',
    refreshListenable: auth,
    redirect: (context, state) {
      if (!supabaseConfigured) return null;
      final loggingIn = state.matchedLocation == '/login';
      if (!auth.signedIn && !loggingIn) return '/login';
      if (auth.signedIn && loggingIn) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (c, s) => const LoginScreen()),
      StatefulShellRoute.indexedStack(
        builder: (c, s, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: '/home', builder: (c, s) => const HomeScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/menu', builder: (c, s) => const MenuScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/reserve', builder: (c, s) => const ReserveScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/orders', builder: (c, s) => const OrdersScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/profile', builder: (c, s) => const ProfileScreen())]),
        ],
      ),
    ],
  );
});
