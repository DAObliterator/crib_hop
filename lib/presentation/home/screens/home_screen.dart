import 'package:crib_hop/presentation/auth/bloc/auth_bloc/authentication_bloc.dart';
import 'package:crib_hop/presentation/auth/repositories/auth_repository.dart';
import 'package:crib_hop/presentation/auth/screens/login_screen.dart';
import 'package:crib_hop/presentation/explore/screens/explore_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // Accessing an existing AuthenticationBloc from the context
    return BlocBuilder<AuthenticationBloc, AuthenticationState>(
      builder: (context, state) {
        if (state.status == AppStatus.authenticated) {
          return const ExploreScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
