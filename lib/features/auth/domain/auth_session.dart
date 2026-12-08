import 'package:equatable/equatable.dart';

class AuthSession extends Equatable {
  const AuthSession({
    required this.token,
    required this.userId,
    required this.name,
  });
  final String token;
  final String userId;
  final String name;

  @override
  List<Object?> get props => [token, userId, name];
}
