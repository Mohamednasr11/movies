import 'package:equatable/equatable.dart';

class ErrorMessageModel extends Equatable{
 final int statusCode;
 final String statusMessage;
 final bool success;
 const ErrorMessageModel({
     required this.statusCode,
     required this.statusMessage,
     this.success = false,
 });

 factory ErrorMessageModel.fromJson(Map<String, dynamic> json) {
    return ErrorMessageModel(
      statusCode: json['status_code'] ?? 0,
      statusMessage: json['status_message'] ?? 'Unknown error',
      success: json['success'] ?? false,
    );
 }

  @override
  List<Object?> get props => [statusCode, statusMessage, success];
}