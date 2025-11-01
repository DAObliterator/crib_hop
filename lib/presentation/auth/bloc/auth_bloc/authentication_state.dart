part of 'authentication_bloc.dart';

enum AppStatus { authenticated, unauthenticated }

final class AuthenticationState extends Equatable {
  const AuthenticationState({User user = User.empty})
      : this._(
    status: user == User.empty
        ? AppStatus.unauthenticated
        : AppStatus.authenticated,
    user: user,
  );

  const AuthenticationState._({required this.status, this.user = User.empty});

  final AppStatus status;
  final User user;

  @override
  List<Object> get props => [status, user];
}