import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:full_stack_todo_app/core/common/snackbars/app_snackbar.dart';
import 'package:full_stack_todo_app/features/auth/bloc/auth_bloc.dart';
import 'package:full_stack_todo_app/features/auth/bloc/auth_event.dart';
import 'package:full_stack_todo_app/features/auth/bloc/auth_state.dart';
import 'package:full_stack_todo_app/features/auth/screens/login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == AuthStatus.unauthenticated) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        } else if (state.status == AuthStatus.failure) {
          AppSnackbar.show(
            context,
            state.errorMsg ?? 'Something went wrong',
          );
        }
      },
      builder: (context, state) {
        final isLoading = state.status == AuthStatus.loading;
        return Scaffold(
          appBar: AppBar(
            title: const Text('TaskFlow'),
            actions: [
              IconButton(
                onPressed: isLoading
                    ? null
                    : () {
                        context.read<AuthBloc>().add(Logout());
                      },
                icon: const Icon(Icons.logout),
                tooltip: 'Log out',
              ),
            ],
          ),
          body: const Center(
            child: Text(
              'Welcome to TaskFlow!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }
}

