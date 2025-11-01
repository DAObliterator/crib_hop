import 'package:crib_hop/presentation/auth/bloc/login/login_cubit.dart';
import 'package:crib_hop/presentation/auth/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/login_card.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => LoginCubit(RepositoryProvider.of<AuthenticationRepository>(context)),
      child: Scaffold(
          appBar: AppBar(
            title: const Text("Cribhop"),
            backgroundColor: Colors.purple,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset("assets/images/cribhop_logo_.png" , width: 200, height: 200,),
                  const SizedBox(height: 50,),
                  const LoginCard()
                ],
              ),
            ),
          ))
      );
  }
}
