import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

import '../errors/failures.dart';

/// Converts a [DioException] into a typed [Failure].
Failure failureFromDio(DioException e) {
  if (e.error is Failure) return e.error! as Failure;
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const TimeoutFailure();
    case DioExceptionType.connectionError:
      return const NetworkFailure();
    case DioExceptionType.badResponse:
      return _fromResponse(e.response);
    case DioExceptionType.badCertificate:
      return const NetworkFailure('Could not establish a secure connection.');
    case DioExceptionType.cancel:
      return const UnknownFailure('The request was cancelled.');
    case DioExceptionType.unknown:
      // Dio wraps JSON decode errors from the response transformer here.
      if (e.error is FormatException) return const ParsingFailure();
      return const UnknownFailure();
  }
}

Failure _fromResponse(Response<dynamic>? r) {
  final status = r?.statusCode ?? 0;
  final (code, serverMessage) = _readError(r?.data);
  switch (status) {
    case 401:
      return const UnauthorizedFailure();
    case 404:
      return NotFoundFailure(serverMessage ?? 'We could not find that.');
    case 409:
      return ConflictFailure(
          serverMessage ?? 'This action conflicts with the current state.',
          code: code);
    default:
      if (status >= 500) {
        return ServerFailure('Something went wrong on our side. '
            'Please try again.', status);
      }
      return ServerFailure(serverMessage ?? 'The request was rejected.', status);
  }
}

/// Reads `{ "error": { "code": ..., "message": ... } }` defensively.
(String?, String?) _readError(Object? data) {
  if (data is Map && data['error'] is Map) {
    final err = data['error'] as Map;
    return (err['code']?.toString(), err['message']?.toString());
  }
  return (null, null);
}

/// Runs [body] and guarantees only [Failure]s escape. Also converts parsing
/// errors (bad JSON shape, unknown enums) to [ParsingFailure].
Future<T> guardApi<T>(Future<T> Function() body) async {
  try {
    return await body();
  } on Failure {
    rethrow;
  } on DioException catch (e) {
    throw failureFromDio(e);
  } on FormatException {
    throw const ParsingFailure();
  } on CheckedFromJsonException {
    throw const ParsingFailure();
  } on TypeError {
    throw const ParsingFailure();
  } catch (_) {
    throw const UnknownFailure();
  }
}

/// Response body must be a JSON object, otherwise it is "unexpected".
Map<String, dynamic> asJsonMap(Response<dynamic> response) {
  final data = response.data;
  if (data is Map<String, dynamic>) return data;
  throw const ParsingFailure();
}
