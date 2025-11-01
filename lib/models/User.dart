

import 'package:equatable/equatable.dart';

class User extends Equatable {

  const User({ required this.email });

  final String email;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
    };
  }


  @override
  List<Object> get props => [email];

  static const empty = User(email: '-');

}