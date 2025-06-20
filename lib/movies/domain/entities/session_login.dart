import 'package:equatable/equatable.dart';

class SessionLogin extends Equatable{
  final String sessionId;
  final bool success;
  const SessionLogin({
    required this.sessionId,
    required this.success,
  });
  @override
  List<Object?> get props => [sessionId,success];
}