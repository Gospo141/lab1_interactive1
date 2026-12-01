import 'package:smart_home/domain/models/user_profile.dart';

abstract class AuthRepository {
  Future<void> register(String name, String email, String password);

  Future<UserProfile> login(String email, String password);

  Future<UserProfile?> currentUser();

  Future<void> logout();
}
