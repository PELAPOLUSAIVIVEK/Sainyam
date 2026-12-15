/// Centralized route path constants. Never hardcode a route string
/// inline in a screen — reference these instead.
class RoutePaths {
  RoutePaths._();

  // Auth
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const accountType = '/account-type';
  static const studentLogin = '/auth/student/login';
  static const studentRegister = '/auth/student/register';
  static const clientLogin = '/auth/client/login';
  static const clientRegister = '/auth/client/register';
  static const otp = '/auth/otp';
  static const forgotPassword = '/auth/forgot-password';
  static const clientPending = '/auth/client/pending';

  // Student shell
  static const studentHome = '/student/home';
  static const studentSearch = '/student/search';
  static const studentFavorites = '/student/favorites';
  static const studentEnquiries = '/student/enquiries';
  static const studentProfile = '/student/profile';

  // Client shell
  static const clientDashboard = '/client/dashboard';
  static const clientInstitute = '/client/institute';
  static const clientEnquiries = '/client/enquiries';
  static const clientAccount = '/client/account';
}
