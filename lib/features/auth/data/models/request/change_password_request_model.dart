class ChangePasswordRequestModel {
  final String newPassword;
  final String confirmPassword;

  ChangePasswordRequestModel({
    required this.newPassword,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      "new_password": newPassword,
      "confirm_password": confirmPassword,
    };
  }
}