import 'package:crib_hop/presentation/auth/bloc/register/register_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RegisterCard extends StatefulWidget {
  const RegisterCard({super.key});

  @override
  State<RegisterCard> createState() => _RegisterCardState();
}

class _RegisterCardState extends State<RegisterCard> {

  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayEmailError = context.select(
          (RegisterCubit cubit) => cubit.state.email.displayError,
    );
    final displayPasswordError = context.select(
        (RegisterCubit cubit) => cubit.state.password.displayError,
    );
    final displayConfirmPasswordError = context.select(
        (RegisterCubit cubit) => cubit.state.confirmedPassword.displayError
    );
    return Card.outlined(
      elevation: 5.0,
      child: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                  "Register",
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(color: Theme.of(context).colorScheme.primary)
              ),
              TextFormField(
                controller: emailController,
                onChanged: (email) => context.read<RegisterCubit>().emailChanged(email),
                decoration: InputDecoration(
                    hintText: "Email",
                    hintStyle: const TextStyle(color: Colors.black),
                  errorText: displayEmailError != null ? "Invalid Email Format" : null
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              TextFormField(
                controller: passwordController,
                onChanged: (password) => context.read<RegisterCubit>().passwordChanged(password),
                decoration: InputDecoration(
                    hintText: "Password",
                    hintStyle: TextStyle(color: Colors.black),
                  errorText: displayPasswordError != null ? "Invalid Password" : null,
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              TextFormField(
                controller: confirmPasswordController,
                onChanged: (confirmedPassword) => context.read<RegisterCubit>().confirmedPasswordChanged(confirmedPassword),
                decoration: InputDecoration(
                    hintText: "Confirm Password",
                    hintStyle: const TextStyle(color: Colors.black),
                    errorText: displayConfirmPasswordError != null ? "Passwords don't match!!!" : null,
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Confirm Password field cannot be empty!!!";
                  }
                  return null;
                },
              ),
              ElevatedButton(
                  onPressed: () {
                    context.read<RegisterCubit>().signUpFormSubmitted();
                  },
                  child: const Text("Register")
              ),
              const SizedBox(
                height: 8,
              ),
              //have a drop down here to select the role
              TextButton(
                  onPressed: () {
                    print("User wants to login");
                    context.go("/login");
                  },
                  child: const Text(
                      "Already have an account? Login to continue!!!"
                  )
              )
            ],
          ),
        ),
      ),
    );
  }
}
