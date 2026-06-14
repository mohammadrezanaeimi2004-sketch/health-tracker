// ============================================
// Auth Events - Login, Register, Logout
// ============================================

part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  const LoginEvent(this.email, this.password);

  @override
  List<Object> get props => [email, password];
}

class RegisterEvent extends AuthEvent {
  final String fullName;
  final String email;
  final String password;

  const RegisterEvent(this.fullName, this.email, this.password);

  @override
  List<Object> get props => [fullName, email, password];
}

class LogoutEvent extends AuthEvent {
  @override
  List<Object> get props => [];
}
