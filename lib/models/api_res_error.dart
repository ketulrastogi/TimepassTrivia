import 'package:timepasstrivia/models/error.dart';

class ApiResError {
  Error? error;

  ApiResError({this.error});

  factory ApiResError.fromJson(Map<String, dynamic> json) => ApiResError(
        error: json['error'] == null
            ? null
            : Error.fromJson(json['error'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'error': this.error?.toJson(),
      };

  @override
  String toString() {
    return 'ApiResError{error: $error}';
  }
}
