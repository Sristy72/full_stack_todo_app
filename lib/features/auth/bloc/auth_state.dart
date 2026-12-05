
enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  failure,
  forgotPasswordSuccess,
}

class AuthState {
  final AuthStatus status;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final bool isRememberMe;
  final bool isTermsAndConditions;
  final String? errorMsg;
  final String? successMsg;
  final String? otp;

  AuthState({
    this.status = AuthStatus.initial,
    this.isPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
    this.isRememberMe = false,
    this.isTermsAndConditions = false,
    this.errorMsg,
    this.successMsg,
    this.otp,
  });

  AuthState copyWith({
    AuthStatus? status,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
    bool? isRememberMe,
    bool? isTermsAndConditions,
    String? errorMsg,
    String? successMsg,
  }) {
    return AuthState(
      status: status ?? this.status,
      isRememberMe: isRememberMe ?? this.isRememberMe,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isConfirmPasswordVisible:
          isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      isTermsAndConditions: isTermsAndConditions ?? this.isTermsAndConditions,
      errorMsg: errorMsg,
      successMsg: successMsg,
    );
  }
}