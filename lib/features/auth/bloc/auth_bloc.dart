
import 'package:bloc/bloc.dart';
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
    on<TermsAndCondition>(_termsAndCondition);
    on<ForgotPass>(_forgotPass);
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

  void _rememberMe(RememberMe event, Emitter<AuthState> emit) {
    emit(state.copyWith(isRememberMe: event.value));
  }

  // Future<void> _login(Login event, Emitter<AuthState> emit) async {
  //   emit(state.copyWith(status: AuthStatus.loading));
  //
  //   try {
  //     final request = LoginRequestModel(
  //       email: event.email,
  //       password: event.password,
  //     );
  //
  //     final response = await authRepository.login(request);
  //     emit(
  //       state.copyWith(status: AuthStatus.authenticated, user: response.user),
  //     );
  //   } catch (e) {
  //     emit(state.copyWith(status: AuthStatus.failure, errorMsg: e.toString()));
  //   }
  // }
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
        name: event.name,
        email: event.email,
        password: event.password, username: '', firstName: '', lastName: '', role: '', phoneNumber: '',
      );
      await authRepository.signUp(register);
      emit(state.copyWith(status: AuthStatus.authenticated));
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
