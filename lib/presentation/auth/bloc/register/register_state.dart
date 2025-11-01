part of 'register_cubit.dart';

final class RegisterState extends Equatable {
  const RegisterState() : this._();

  const RegisterState._({
    this.email = const Email.pure(),
    this.password = const Password.pure(),
    this.confirmedPassword = const ConfirmedPassword.pure(),
    this.status = FormzSubmissionStatus.initial,
    this.errorMessage,
  });

  final Email email;
  final Password password;
  final ConfirmedPassword confirmedPassword;
  final FormzSubmissionStatus status;
  final String? errorMessage;

  RegisterState withEmail(String email) {
    return RegisterState._(
      email: Email.dirty(email),
      password: password,
      confirmedPassword: confirmedPassword,
    );
  }

  RegisterState withPassword(String password) {
    return RegisterState._(
      email: email,
      password: Password.dirty(password),
      confirmedPassword: ConfirmedPassword.dirty(
        password: password,
        value: confirmedPassword.value,
      ),
    );
  }

  RegisterState withConfirmedPassword(String confirmedPassword) {
    return RegisterState._(
      email: email,
      password: password,
      confirmedPassword: ConfirmedPassword.dirty(
        password: password.value,
        value: confirmedPassword,
      ),
    );
  }

  RegisterState withSubmissionInProgress() {
    return RegisterState._(
      email: email,
      password: password,
      confirmedPassword: confirmedPassword,
      status: FormzSubmissionStatus.inProgress,
    );
  }

  RegisterState withSubmissionSuccess() {
    return RegisterState._(
      email: email,
      password: password,
      confirmedPassword: confirmedPassword,
      status: FormzSubmissionStatus.success,
    );
  }

  RegisterState withSubmissionFailure([String? error]) {
    return RegisterState._(
      email: email,
      password: password,
      confirmedPassword: confirmedPassword,
      status: FormzSubmissionStatus.failure,
      errorMessage: error,
    );
  }

  bool get isValid => Formz.validate([email, password, confirmedPassword]);

  @override
  List<Object?> get props => [
    email,
    password,
    confirmedPassword,
    status,
    errorMessage,
  ];
}