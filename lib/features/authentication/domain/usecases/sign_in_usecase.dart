import 'package:blue_courage/features/authentication/domain/entities/user_entity.dart';
import 'package:blue_courage/features/authentication/domain/repositories/auth_repository.dart';

class SignInUseCase {
  SignInUseCase(this._repository);

  final AuthRepository _repository;

  Future<UserEntity> call({required String email, required String password}) {
    return _repository.signIn(email: email, password: password);
  }
}
