import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:full_stack_todo_app/core/network/api_client.dart';
import 'package:full_stack_todo_app/core/network/api_exception.dart';
import 'package:full_stack_todo_app/core/network/service/auth_storage_service.dart';
import 'package:full_stack_todo_app/core/network/service/secure_storage_service.dart';
import 'package:full_stack_todo_app/features/auth/bloc/auth_bloc.dart';
import 'package:full_stack_todo_app/features/auth/data/models/request/sign_in_request_model.dart';
import 'package:full_stack_todo_app/features/auth/data/models/response/sign_in_response_model.dart';
import 'package:full_stack_todo_app/features/auth/data/repository/auth_repository.dart';
import 'package:full_stack_todo_app/features/auth/screens/login_screen.dart';

class FakeLoginAuthRepository extends AuthRepository {
  LoginRequestModel? lastLoginRequest;
  bool shouldFail = false;

  FakeLoginAuthRepository()
      : super(
          apiClient: ApiClient(),
          authStorageService: AuthStorageService(SecureStorageService()),
        );

  @override
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    lastLoginRequest = request;
    if (shouldFail) {
      throw ApiException(message: 'Invalid email or password', statusCode: 401);
    }
    return LoginResponseModel(
      accessToken: 'fake_access_token',
      tokenType: 'bearer',
    );
  }
}

Widget _buildLoginApp(AuthBloc authBloc) {
  return BlocProvider<AuthBloc>.value(
    value: authBloc,
    child: const MaterialApp(
      home: LoginScreen(),
    ),
  );
}

void main() {
  testWidgets('LoginScreen validates email and password fields',
      (tester) async {
    final repo = FakeLoginAuthRepository();
    final bloc = AuthBloc(authRepository: repo);
    addTearDown(bloc.close);

    await tester.pumpWidget(_buildLoginApp(bloc));

    final loginButton = find.widgetWithText(ElevatedButton, 'Log in');
    await tester.ensureVisible(loginButton);
    await tester.tap(loginButton);
    await tester.pump();

    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
    expect(repo.lastLoginRequest, isNull);
  });

  testWidgets('LoginScreen toggles password visibility', (tester) async {
    final repo = FakeLoginAuthRepository();
    final bloc = AuthBloc(authRepository: repo);
    addTearDown(bloc.close);

    await tester.pumpWidget(_buildLoginApp(bloc));

    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
    await tester.tap(find.byIcon(Icons.visibility_off_outlined));
    await tester.pump();
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
  });

  testWidgets('LoginScreen submits form and navigates to HomeScreen on success',
      (tester) async {
    final repo = FakeLoginAuthRepository();
    final bloc = AuthBloc(authRepository: repo);
    addTearDown(bloc.close);

    await tester.pumpWidget(_buildLoginApp(bloc));

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'john@example.com');
    await tester.enterText(fields.at(1), 'secret123');

    final loginButton = find.widgetWithText(ElevatedButton, 'Log in');
    await tester.ensureVisible(loginButton);
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    expect(repo.lastLoginRequest, isNotNull);
    expect(repo.lastLoginRequest!.email, 'john@example.com');
    expect(repo.lastLoginRequest!.password, 'secret123');
    expect(find.text('Welcome to TaskFlow!'), findsOneWidget);
  });

  testWidgets('LoginScreen shows error snackbar when login fails',
      (tester) async {
    final repo = FakeLoginAuthRepository()..shouldFail = true;
    final bloc = AuthBloc(authRepository: repo);
    addTearDown(bloc.close);

    await tester.pumpWidget(_buildLoginApp(bloc));

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'john@example.com');
    await tester.enterText(fields.at(1), 'wrongpass');

    final loginButton = find.widgetWithText(ElevatedButton, 'Log in');
    await tester.ensureVisible(loginButton);
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    expect(find.text('Invalid email or password'), findsOneWidget);
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
