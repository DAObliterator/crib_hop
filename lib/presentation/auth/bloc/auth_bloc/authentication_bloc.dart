import "package:bloc/bloc.dart";
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:crib_hop/models/User.dart';
import 'package:crib_hop/presentation/auth/repositories/auth_repository.dart';
part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc extends Bloc<  AuthenticationEvent , AuthenticationState > {

  AuthenticationBloc({required AuthenticationRepository authenticationRepository})
      : _authenticationRepository = authenticationRepository,
        super(AuthenticationState(user: authenticationRepository.currentUser)) {
    on<AppUserSubscriptionRequested>(_onUserSubscriptionRequested);
    on<AppLogoutPressed>(_onLogoutPressed);
  }

  final AuthenticationRepository _authenticationRepository;

  Future<void> _onUserSubscriptionRequested(
      AppUserSubscriptionRequested event,
      Emitter<AuthenticationState> emit,
      ) {
    return emit.onEach(
      _authenticationRepository.user,
      onData: (user) => emit(AuthenticationState(user: user)),
      onError: addError,
    );
  }

  void _onLogoutPressed(
      AppLogoutPressed event,
      Emitter<AuthenticationState> emit,
      ) {
    _authenticationRepository.logOut();
  }

}