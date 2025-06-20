import 'package:equatable/equatable.dart';

class RequestTokenLogin extends Equatable {
  final String requestToken;
  final bool? success;
  final String expiresAt;

  const RequestTokenLogin({
    required this.requestToken,
    required this.expiresAt,
    required this.success,
  });

  @override
  List<Object?> get props => [requestToken, expiresAt, success];
}
