part of "authentication_bloc.dart";

sealed class AuthenticationEvent {
  const AuthenticationEvent();
}

final class AppUserSubscriptionRequested extends AuthenticationEvent {
  const AppUserSubscriptionRequested();
}

final class AppLogoutPressed extends AuthenticationEvent {
  const AppLogoutPressed();
}