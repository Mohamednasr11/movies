import 'package:movies/core/network/error_message.dart';

class ServerException implements Exception {
  final ErrorMessageModel errorMessageModel;

  const ServerException({required this.errorMessageModel});
}
class LocalDatabaseException implements Exception {
  final String message;

  const LocalDatabaseException({required this.message});

}