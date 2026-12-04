import 'package:full_stack_todo_app/features/auth/data/models/request/sign_up_request_model.dart';
import 'package:full_stack_todo_app/features/auth/data/models/response/sign_up_response_model.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/constants/api_constant.dart';
import '../../../../core/network/service/auth_storage_service.dart';
import '../../bloc/auth_event.dart';

class AuthRepository {
  final ApiClient apiClient;
  final AuthStorageService authStorageService;

  AuthRepository({required this.apiClient, required this.authStorageService});

  // Future<LoginResponseModel> login(LoginRequestModel request) async {
  //   final response = await apiClient.post(ApiConstants.login, data: request.toJson());
  //
  //   final loginResponse = LoginResponseModel.fromJson(response.data);
  //
  //   await authStorageService.saveAccessToken(loginResponse.accessToken);
  //   await authStorageService.saveRefreshToken(loginResponse.refreshToken);
  //   await authStorageService.saveUserId(loginResponse.user.id);
  //
  //   return loginResponse;
  // }

  Future<SignupResponseModel> signUp(SignupRequestModel register)async{
    final response =  await apiClient.post(ApiConstants.register, data: register.toJson());

    final registerResponse = SignupResponseModel.fromJson(response.data);

    return registerResponse;
  }

  // Future<ForgotPasswordResponseModel> forgotPass(
  //     ForgotPasswordRequestModel request) async {
  //   final response =
  //   await apiClient.post(ApiConstants.forgotPass, data: request.toJson());
  //
  //   final forgotPassResponse =
  //   ForgotPasswordResponseModel.fromJson(response.data);
  //   return forgotPassResponse;
  // }

  Future logout()async{
    await authStorageService.clearToken();
  }

}