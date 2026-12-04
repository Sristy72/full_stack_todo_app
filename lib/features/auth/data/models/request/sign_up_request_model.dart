class SignupRequestModel {
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String password;
  final String role;
  final String phoneNumber;

  const SignupRequestModel({
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.password,
    required this.role,
    required this.phoneNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'password': password,
      'role': role,
      'phone_number': phoneNumber,
    };
  }
}