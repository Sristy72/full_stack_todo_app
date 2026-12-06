import 'package:bloc/bloc.dart';
import 'package:full_stack_todo_app/features/auth/data/models/request/sign_in_request_model.dart';
import 'package:full_stack_todo_app/features/auth/data/models/request/sign_up_request_model.dart';
import '../data/repository/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthState()) {
    on<Login>(_login);
    on<Signup>(_signUp);
    on<Logout>(_logout);
    on<RememberMe>(_rememberMe);
    on<PasswordVisibilityCheck>(_passwordVisibilityCheck);
    on<ConfirmPasswordVisibilityCheck>(_confirmPasswordVisibilityCheck);
    on<TermsAndCondition>(_termsAndCondition);
    //on<ForgotPass>(_forgotPass);
  }

  void _termsAndCondition(TermsAndCondition event, Emitter<AuthState> emit) {
    emit(state.copyWith(isTermsAndConditions: event.value));
  }

  void _passwordVisibilityCheck(
    PasswordVisibilityCheck event,
    Emitter<AuthState> emit,
  ) {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  void _confirmPasswordVisibilityCheck(
    ConfirmPasswordVisibilityCheck event,
    Emitter<AuthState> emit,
  ) {
    emit(
      state.copyWith(
        isConfirmPasswordVisible: !state.isConfirmPasswordVisible,
      ),
    );
  }

  void _rememberMe(RememberMe event, Emitter<AuthState> emit) {
    emit(state.copyWith(isRememberMe: event.value));
  }

  Future<void> _login(Login event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final request = LoginRequestModel(
        username: event.username,
        password: event.password,
      );

      await authRepository.login(request);
      emit(
        state.copyWith(
          status: AuthStatus.authenticated,
          successMsg: 'Logged in successfully!',
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: AuthStatus.failure, errorMsg: e.toString()));
    }
  }
  //
  // Future<void> _forgotPass(ForgotPass event, Emitter<AuthState> emit) async {
  //   emit(state.copyWith(status: AuthStatus.loading));
  //   try {
  //     final request = ForgotPasswordRequestModel(email: event.email);
  //     final response = await authRepository.forgotPass(request);
  //     emit(
  //       state.copyWith(
  //         status: AuthStatus.forgotPasswordSuccess,
  //         successMsg: 'OTP sent to your email',
  //       ),
  //     );
  //   } catch (e) {
  //     emit(state.copyWith(status: AuthStatus.failure, errorMsg: e.toString()));
  //   }
  // }

  Future<void> _signUp(Signup event, Emitter<AuthState> emit) async {
    // if (!event.termsCondition) {
    //   emit(
    //     state.copyWith(
    //       status: AuthStatus.failure,
    //       errorMsg: 'Please accept the terms and conditions',
    //     ),
    //   );
    //   return;
    // }
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final register = SignupRequestModel(
        username: event.username,
        firstName: event.firstName,
        lastName: event.lastName,
        role: event.role,
        phoneNumber: event.phoneNumber,
        email: event.email,
        password: event.password,
      );
      await authRepository.signUp(register);
      emit(
        state.copyWith(
          status: AuthStatus.authenticated,
          successMsg: 'Account created successfully! Please log in.',
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: AuthStatus.failure, errorMsg: e.toString()));
    }
  }

  Future<void> _logout(Logout event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      await authRepository.logout();
      emit(state.copyWith(status: AuthStatus.unauthenticated));
    } catch (e) {
      emit(state.copyWith(status: AuthStatus.failure, errorMsg: e.toString()));
    }
  }
}
