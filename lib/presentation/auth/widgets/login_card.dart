import 'package:crib_hop/presentation/auth/bloc/login/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:go_router/go_router.dart';



class LoginCard extends StatefulWidget {
  const LoginCard({super.key});

  @override
  State<LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends State<LoginCard> {

  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;


  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();

  }

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();

  }

  @override
  Widget build(BuildContext context) {
    final displayEmailError = context.select(
          (LoginCubit cubit) => cubit.state.email.displayError,
    );
    final displayPasswordError = context.select(
          (LoginCubit cubit) => cubit.state.password.displayError,
    );
    return Card.outlined(
      elevation: 5.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
                "Login",
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(color: Theme.of(context).colorScheme.primary)
            ),
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                hintText: "Email",
                hintStyle: TextStyle(color: Colors.black),
                errorText: displayEmailError != null ? "Invalid email format" : null,
              ),
              onChanged: (email) {
                  context.read<LoginCubit>().emailChanged(email);
              },
            ),
            const SizedBox(
              height: 10,
            ),
            TextFormField(
              controller: _passwordController,
              decoration: InputDecoration(
                hintText: "Password",
                hintStyle: TextStyle(color: Colors.black),
                errorText: displayPasswordError != null ? "Invalid Password" : null,
              ),
              onChanged: (password) {
                context.read<LoginCubit>().passwordChanged(password);
              },
            ),
            const SizedBox(
              height: 10,
            ),
            ElevatedButton(
                onPressed: () {
                  print("submitting credentials");
                  context.read<LoginCubit>().logInWithCredentials();
                },
                child: const Text("login"),
            ),
            TextButton(
                onPressed: () {
                  print("go to register page");
                  context.go("/register");
                },
                child: const Text("Create new account")
            )
          ],
        ),
      ),
    );
  }
}
