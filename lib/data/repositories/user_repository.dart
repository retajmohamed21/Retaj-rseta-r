import '../models/user_model.dart';

abstract class IUserRepository {
  Future<UserModel?> getCurrentUser();
  Future<bool> logout();
}

class UserRepository implements IUserRepository {
  static const UserModel _mockUser = UserModel(
    id: 'u1',
    name: 'Amelia Renata',
    email: 'amelia.renata@email.com',
    imageUrl: 'https://randomuser.me/api/portraits/women/68.jpg',
    heartRate: 215,
    calories: 756,
    weightLbs: 103,
  );

  bool _isLoggedIn = true;

  @override
  Future<UserModel?> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _isLoggedIn ? _mockUser : null;
  }

  @override
  Future<bool> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _isLoggedIn = false;
    return true;
  }
}
