import 'package:crib_hop/presentation/auth/bloc/register/register_cubit.dart';
import 'package:crib_hop/presentation/auth/repositories/auth_repository.dart';
import 'package:crib_hop/presentation/auth/widgets/register_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:crib_hop/presentation/auth/bloc/register/register_cubit.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  late final String? emailValidationError;
  late final String? passwordValidationError;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (BuildContext context) => RegisterCubit(RepositoryProvider.of<AuthenticationRepository>(context)),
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
                    const RegisterCard()
                  ],
                ),
              ),
            ))
        );
  }
}
