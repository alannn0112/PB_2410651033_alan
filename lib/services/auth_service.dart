
class AuthService {
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    const String dummyEmail = 'user@example.com';
    const String dummyPassword = 'password123';

    return email == dummyEmail && password == dummyPassword;
  }
}
