abstract class AuthEvent {}

class Login extends AuthEvent {
  final String username;
  final String password;

  Login({required this.username, required this.password});
}

class Signup extends AuthEvent {
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String role;
  final String phoneNumber;
  final String password;

  Signup({
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.role = 'user',
    required this.phoneNumber,
    required this.password,
  });
}

class ForgotPass extends AuthEvent {
  final String email;

  ForgotPass({required this.email});
}

class Logout extends AuthEvent {}

class PasswordVisibilityCheck extends AuthEvent {}

class ConfirmPasswordVisibilityCheck extends AuthEvent {}

class RememberMe extends AuthEvent {
  final bool value;

  RememberMe(this.value);
}

class TermsAndCondition extends AuthEvent {
  final bool value;

  TermsAndCondition(this.value);
}
