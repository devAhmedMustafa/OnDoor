import '../models/user.dart';

class AuthRepository {
  Future<User> login(String username, String password) async {
    // Basic fake login implementation
    await Future.delayed(const Duration(milliseconds: 400));
    return User(id: 'u1', name: username, email: '$username@example.com');
  }
}
