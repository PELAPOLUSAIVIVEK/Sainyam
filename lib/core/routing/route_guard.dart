import '../../features/auth/providers/auth_status_provider.dart';
import 'route_paths.dart';

/// What level of access a route requires. Screens don't check this
/// themselves — app_router.dart's redirect() checks it before the
/// screen is ever built.
enum RouteGuardLevel {
  public,
  requiresAuth,
  requiresStudent,
  requiresApprovedClient,
}

/// Maps a path to the guard level it needs. Unlisted paths default to
/// `public` — be deliberate about adding new protected routes here.
RouteGuardLevel guardLevelFor(String path) {
  if (path.startsWith('/student')) return RouteGuardLevel.requiresStudent;
  if (path == RoutePaths.clientDashboard ||
      path == RoutePaths.clientInstitute ||
      path == RoutePaths.clientEnquiries ||
      path == RoutePaths.clientAccount) {
    return RouteGuardLevel.requiresApprovedClient;
  }
  return RouteGuardLevel.public;
}

/// Decides whether `status` is allowed to view `path`.
/// Returns a redirect path, or null if the visit is allowed as-is.
///
/// IMPORTANT: this is UX routing only (Section 51/6 of the brief).
/// The backend, once connected, is the real authorization boundary —
/// every repository call is written to expect an `unauthorized`
/// Failure regardless of what this guard decided.
String? resolveRedirect({
  required AuthStatus status,
  required String path,
}) {
  final level = guardLevelFor(path);

  switch (level) {
    case RouteGuardLevel.public:
      return null;

    case RouteGuardLevel.requiresStudent:
      if (status == AuthStatus.authenticatedStudent) return null;
      return RoutePaths.studentLogin;

    case RouteGuardLevel.requiresApprovedClient:
      if (status == AuthStatus.authenticatedClientApproved) return null;
      if (status == AuthStatus.authenticatedClientPending) {
        return RoutePaths.clientPending;
      }
      return RoutePaths.clientLogin;

    case RouteGuardLevel.requiresAuth:
      if (status == AuthStatus.unauthenticated) return RoutePaths.studentLogin;
      return null;
  }
}
