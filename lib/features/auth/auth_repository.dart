class AuthRepository {
  Future<bool> loginStudent(
    String email,
    String password,
  ) async {
    await Future.delayed(
      const Duration(seconds: 1),
    );

    if (email == 'student@gmail.com' &&
        password == '123456') {
      return true;
    }

    return false;
  }

  Future<bool> registerStudent({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    await Future.delayed(
      const Duration(seconds: 1),
    );

    return true;
  }

  Future<bool> sendResetLink(
    String email,
  ) async {
    await Future.delayed(
      const Duration(seconds: 1),
    );

    return true;
  }
}