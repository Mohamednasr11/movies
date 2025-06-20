import 'package:equatable/equatable.dart';

class ValidateLogin extends Equatable{
  final bool success;
  final String requestToken;
  final String username;
  final String password;
  const ValidateLogin({
    required this.success,
    required this.requestToken,
    required this.username,
    required this.password,
  });
  @override
  List<Object?> get props => [success,requestToken, username,password];

}