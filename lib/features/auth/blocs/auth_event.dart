import 'package:equatable/equatable.dart';
import '../../auth/models/user.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class AppStarted extends AuthEvent {}

class LoggedIn extends AuthEvent {
  final User user;
  const LoggedIn(this.user);
  @override
  List<Object?> get props => [user];
}

class LoggedOut extends AuthEvent {}

class LoginRequested extends AuthEvent {
  final String username;
  final String password;
  const LoginRequested(this.username, this.password);
  @override
  List<Object?> get props => [username, password];
}
