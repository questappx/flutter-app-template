import 'package:blue_courage/features/authentication/domain/entities/user_entity.dart';
import 'package:blue_courage/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<UserEntity> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return UserEntity(email: email, name: 'Blue Courage User');
  }
}
