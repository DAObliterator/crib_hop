import 'package:crib_hop/presentation/auth/bloc/auth_bloc/authentication_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cribhop"),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
         child: Column(
           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
           crossAxisAlignment: CrossAxisAlignment.center,
           children: [
             Text(
               "Explore Screen",
               style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                 color: Theme.of(context).primaryColor
               ),
             ),
             TextButton(
                 onPressed: () {
                   context.read<AuthenticationBloc>().add(AppLogoutPressed());
                 },
                 child: Text("logout")
             )
           ],
         ),
      ),

    );
  }
}
