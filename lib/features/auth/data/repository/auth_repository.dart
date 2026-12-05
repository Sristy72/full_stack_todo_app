import 'package:dio/dio.dart';
import 'package:full_stack_todo_app/features/auth/data/models/request/sign_up_request_model.dart';
import 'package:full_stack_todo_app/features/auth/data/models/response/sign_up_response_model.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/constants/api_constant.dart';
import '../../../../core/network/service/auth_storage_service.dart';
import '../models/request/sign_in_request_model.dart';
import '../models/response/sign_in_response_model.dart';

class AuthRepository {
  final ApiClient apiClient;
  final AuthStorageService authStorageService;

  AuthRepository({required this.apiClient, required this.authStorageService});

  Future<LoginResponseModel> login(LoginRequestModel request) async {
    final response = await apiClient.post(
      ApiConstants.login,
      data: request.toJson(),
    );

    final rawData = response.data;
    final Map<String, dynamic> payload = rawData is Map<String, dynamic>
        ? (rawData['data'] is Map<String, dynamic>
            ? rawData['data'] as Map<String, dynamic>
            : rawData)
        : <String, dynamic>{};

    final loginResponse = LoginResponseModel.fromJson(payload);

    if (loginResponse.accessToken.isNotEmpty) {
      await authStorageService.saveAccessToken(loginResponse.accessToken);
    }
    return loginResponse;
  }

  Future<Response<dynamic>> login(LoginRequestModel request) async {
    return await apiClient.post(
        ApiConstants.login,
        data: request.toJson(),
      options: Options(
        contentType: Headers.formUrlEncodedContentType,
      ),
    );
  }

  Future<SignupResponseModel> signUp(SignupRequestModel register) async {
    final response = await apiClient.post(
      ApiConstants.register,
      data: register.toJson(),
    );

    final rawData = response.data;
    final Map<String, dynamic> payload = rawData is Map<String, dynamic>
        ? (rawData['data'] is Map<String, dynamic>
              ? rawData['data'] as Map<String, dynamic>
              : (rawData['user'] is Map<String, dynamic>
                    ? rawData['user'] as Map<String, dynamic>
                    : rawData))
        : <String, dynamic>{};

    return SignupResponseModel.fromJson(payload);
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

  Future logout() async {
    await authStorageService.clearToken();
  }
}
