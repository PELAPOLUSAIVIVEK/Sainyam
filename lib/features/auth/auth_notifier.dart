import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_repository.dart';
import 'providers/auth_status_provider.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    ref,
    ref.read(authRepositoryProvider),
  );
});

enum AuthState {
  unauthenticated,
  loading,
  authenticated,
}

class AuthNotifier extends StateNotifier<AuthState> {
  final Ref ref;
  final AuthRepository repository;

  AuthNotifier(this.ref, this.repository)
      : super(AuthState.unauthenticated);

  Future<bool> loginStudent(
    String email,
    String password,
  ) async {
    state = AuthState.loading;

    try {
      final success = await repository.loginStudent(
        email,
        password,
      );

      if (success) {
        // Tell GoRouter that a student is authenticated.
        ref.read(authStatusProvider.notifier).state =
            AuthStatus.authenticatedStudent;

        state = AuthState.authenticated;
        return true;
      }

      state = AuthState.unauthenticated;
      return false;
    } catch (e) {
      state = AuthState.unauthenticated;
      return false;
    }
  }

  void logout() {
    state = AuthState.unauthenticated;

    ref.read(authStatusProvider.notifier).state =
        AuthStatus.unauthenticated;
  }
}