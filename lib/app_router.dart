import 'dart:async';

import 'package:crib_hop/presentation/auth/bloc/auth_bloc/authentication_bloc.dart';
import 'package:crib_hop/presentation/auth/screens/login_screen.dart';
import 'package:crib_hop/presentation/auth/screens/register_screen.dart';
import 'package:crib_hop/presentation/explore/screens/explore_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:crib_hop/presentation/home/screens/home_screen.dart';


class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
          (dynamic _) => notifyListeners(),
    );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

GoRouter createRouter(BuildContext context) {
  return GoRouter(
    initialLocation: '/login',
    refreshListenable: GoRouterRefreshStream(
      BlocProvider.of<AuthenticationBloc>(context).stream,
    ),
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
        path: '/explore',
        builder: (context, state) => const ExploreScreen(),
      ),
    ],
    redirect: (context, state) {
      final authBloc = context.read<AuthenticationBloc>();
      final isAuthenticated =
          authBloc.state.status == AppStatus.authenticated;

      if (!isAuthenticated &&
          state.fullPath != '/login' &&
          state.fullPath != '/register') {
        return '/login';
      }
      if (isAuthenticated && state.fullPath == '/login') {
        return '/explore';
      }
      return null;
    },
  );
}


