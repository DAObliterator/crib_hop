import 'package:crib_hop/presentation/auth/bloc/auth_bloc/authentication_bloc.dart';
import 'package:crib_hop/presentation/auth/repositories/auth_repository.dart';
import 'package:crib_hop/presentation/auth/screens/register_screen.dart';
import 'package:crib_hop/presentation/home/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';
import 'package:crib_hop/app_router.dart';
import 'package:crib_hop/di.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setup();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final authenticationRepository = AuthenticationRepository();

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthenticationRepository>.value(
          value: authenticationRepository,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthenticationBloc>(
            create: (context) => AuthenticationBloc(
              authenticationRepository: authenticationRepository,
            ),
          ),
        ],
        child: MyApp(),
      ),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final router = createRouter(context);
    context.read<AuthenticationBloc>().add(AppUserSubscriptionRequested());
    return MaterialApp.router(
      routerConfig: router,
      title: 'Flutter Demo',
      theme: ThemeData(
        fontFamily: 'Poppins',
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFF5E17EB),     // Purple accent
          onPrimary: Colors.white,
          secondary: Color(0xFFFFA500),   // Orange star
          onSecondary: Colors.white,
          background: Color(0xFFF8F4FF),  // Light lavender background
          onBackground: Color(0xFF2D1B69),
          surface: Colors.white,
          onSurface: Color(0xFF3E2E84),
          error: Color(0xFFD32F2F),
          onError: Colors.white,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF2D1B69)),
          headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: Color(0xFF3E2E84)),
          bodyLarge: TextStyle(fontSize: 16, color: Color(0xFF4A4A4A)),
          bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF6F6F6F)),
          labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF5E17EB)),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF5E17EB),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
    );
  }
}
