import 'package:formz/formz.dart';

enum ConfirmedPasswordError {
  different
}

class ConfirmedPassword extends FormzInput<String, ConfirmedPasswordError> {
  final String password;

  const ConfirmedPassword.pure({this.password = ''}) : super.pure('');
  const ConfirmedPassword.dirty({required this.password, String value = ''}) : super.dirty(value);

  //this controls the isValid property which is present in the class of which this is a sub class
  @override
  ConfirmedPasswordError? validator(String value) {
    return password == value ? null : ConfirmedPasswordError.different;
  }
}
