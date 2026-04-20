import 'package:blue_courage/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:blue_courage/features/authentication/domain/repositories/auth_repository.dart';
import 'package:blue_courage/features/authentication/domain/usecases/sign_in_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl();
});

final signInUseCaseProvider = Provider<SignInUseCase>((ref) {
  return SignInUseCase(ref.watch(authRepositoryProvider));
});
