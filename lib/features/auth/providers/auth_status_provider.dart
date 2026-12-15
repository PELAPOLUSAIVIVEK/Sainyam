import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The four states the router uses for navigation.
enum AuthStatus {
  unauthenticated,
  authenticatedStudent,
  authenticatedClientPending,
  authenticatedClientApproved,
}

/// Current authentication status.
///
/// This is used by GoRouter and the route guard.
final authStatusProvider = StateProvider<AuthStatus>((ref) {
  return AuthStatus.unauthenticated;
});