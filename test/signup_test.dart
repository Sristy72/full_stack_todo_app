import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:full_stack_todo_app/core/network/api_client.dart';
import 'package:full_stack_todo_app/core/network/api_exception.dart';
import 'package:full_stack_todo_app/core/network/service/auth_storage_service.dart';
import 'package:full_stack_todo_app/core/network/service/secure_storage_service.dart';
import 'package:full_stack_todo_app/features/auth/bloc/auth_bloc.dart';
import 'package:full_stack_todo_app/features/auth/data/models/request/sign_up_request_model.dart';
import 'package:full_stack_todo_app/features/auth/data/models/response/sign_up_response_model.dart';
import 'package:full_stack_todo_app/features/auth/data/repository/auth_repository.dart';
import 'package:full_stack_todo_app/features/auth/screens/signup_screen.dart';

class FakeAuthRepository extends AuthRepository {
  SignupRequestModel? lastRequest;
  bool shouldFail = false;

  FakeAuthRepository()
      : super(
          apiClient: ApiClient(),
          authStorageService: AuthStorageService(SecureStorageService()),
        );

  @override
  Future<SignupResponseModel> signUp(SignupRequestModel register) async {
    lastRequest = register;
    if (shouldFail) {
      throw ApiException(message: 'Email already exists', statusCode: 400);
    }
    return SignupResponseModel(
      username: register.username,
      email: register.email,
      firstName: register.firstName,
      lastName: register.lastName,
      role: register.role,
      phoneNumber: register.phoneNumber,
    );
  }
}

Widget _buildTestApp(AuthBloc authBloc) {
  return BlocProvider<AuthBloc>.value(
    value: authBloc,
    child: MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignupScreen()),
                );
              },
              child: const Text('Go to Sign Up'),
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('SignupScreen validates required fields', (tester) async {
    final repo = FakeAuthRepository();
    final bloc = AuthBloc(authRepository: repo);
    addTearDown(bloc.close);

    await tester.pumpWidget(_buildTestApp(bloc));
    await tester.tap(find.text('Go to Sign Up'));
    await tester.pumpAndSettle();

    final createButton = find.widgetWithText(ElevatedButton, 'Create Account');
    await tester.ensureVisible(createButton);
    await tester.tap(createButton);
    await tester.pump();

    expect(find.text('First name is required'), findsOneWidget);
    expect(find.text('Last name is required'), findsOneWidget);
    expect(find.text('Username is required'), findsOneWidget);
    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Phone number is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
    expect(find.text('Confirm password is required'), findsOneWidget);
    expect(repo.lastRequest, isNull);
  });

  testWidgets('SignupScreen submits form and navigates back on success',
      (tester) async {
    final repo = FakeAuthRepository();
    final bloc = AuthBloc(authRepository: repo);
    addTearDown(bloc.close);

    await tester.pumpWidget(_buildTestApp(bloc));
    await tester.tap(find.text('Go to Sign Up'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'John');
    await tester.enterText(fields.at(1), 'Doe');
    await tester.enterText(fields.at(2), 'johndoe');
    await tester.enterText(fields.at(3), 'john@example.com');
    await tester.enterText(fields.at(4), '+1234567890');
    await tester.enterText(fields.at(5), 'secret123');
    await tester.enterText(fields.at(6), 'secret123');

    final createButton = find.widgetWithText(ElevatedButton, 'Create Account');
    await tester.ensureVisible(createButton);
    await tester.tap(createButton);
    await tester.pumpAndSettle();

    expect(repo.lastRequest, isNotNull);
    expect(repo.lastRequest!.username, 'johndoe');
    expect(repo.lastRequest!.email, 'john@example.com');
    expect(repo.lastRequest!.firstName, 'John');
    expect(repo.lastRequest!.lastName, 'Doe');
    expect(repo.lastRequest!.phoneNumber, '+1234567890');
    expect(repo.lastRequest!.role, 'user');
    expect(
      find.text('Account created successfully! Please log in.'),
      findsOneWidget,
    );
    expect(find.text('Go to Sign Up'), findsOneWidget);
  });

  testWidgets('SignupScreen shows error snackbar when repository fails',
      (tester) async {
    final repo = FakeAuthRepository()..shouldFail = true;
    final bloc = AuthBloc(authRepository: repo);
    addTearDown(bloc.close);

    await tester.pumpWidget(_buildTestApp(bloc));
    await tester.tap(find.text('Go to Sign Up'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'John');
    await tester.enterText(fields.at(1), 'Doe');
    await tester.enterText(fields.at(2), 'johndoe');
    await tester.enterText(fields.at(3), 'john@example.com');
    await tester.enterText(fields.at(4), '1234567890');
    await tester.enterText(fields.at(5), 'secret123');
    await tester.enterText(fields.at(6), 'secret123');

    final createButton = find.widgetWithText(ElevatedButton, 'Create Account');
    await tester.ensureVisible(createButton);
    await tester.tap(createButton);
    await tester.pumpAndSettle();

    expect(find.text('Email already exists'), findsOneWidget);
    expect(find.text('Create Account'), findsWidgets);
  });
}
