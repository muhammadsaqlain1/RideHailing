import 'package:equatable/equatable.dart';

/// Typed failures. Repositories throw these; notifiers catch them and turn
/// them into user-friendly UI state. Pure Dart (no Flutter imports).
sealed class Failure extends Equatable implements Exception {
  const Failure(this.message);

  /// User-friendly message, safe to show in the UI.
  final String message;

  /// Whether retrying the same request could plausibly succeed.
  bool get isRetryable => false;

  @override
  List<Object?> get props => [message];

  @override
  String toString() => '$runtimeType: $message';
}

/// No connectivity / connection refused.
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection.']);
  @override
  bool get isRetryable => true;
}

class TimeoutFailure extends Failure {
  const TimeoutFailure([super.message = 'The request timed out.']);
  @override
  bool get isRetryable => true;
}

class ServerFailure extends Failure {
  const ServerFailure([
    super.message = 'Something went wrong on our side.',
    this.statusCode,
  ]);
  final int? statusCode;
  @override
  bool get isRetryable => (statusCode ?? 500) >= 500;
  @override
  List<Object?> get props => [message, statusCode];
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Your session has expired.']);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'We could not find that.']);
}

/// HTTP 409, e.g. cancelling a ride that is already completed.
class ConflictFailure extends Failure {
  const ConflictFailure(super.message, {this.code});
  final String? code;
  @override
  List<Object?> get props => [message, code];
}

/// Response was malformed or not what we expected.
class ParsingFailure extends Failure {
  const ParsingFailure([
    super.message = 'We received an unexpected response. Please try again.',
  ]);
}

/// A local business rule blocked the action (e.g. invalid state transition).
class InvalidStateFailure extends Failure {
  const InvalidStateFailure(super.message);
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Something went wrong.']);
}
