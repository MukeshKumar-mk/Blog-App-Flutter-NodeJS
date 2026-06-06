import 'package:blog_app/core/errors/failures.dart';
import 'package:blog_app/features/auth/domain/entities/user_entity.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthInitial());

  Future<void> signIn(String email, String password) async {
    emit(const AuthLoading());
    await Future<void>.delayed(const Duration(seconds: 1));

    final Either<Failure, UserEntity> result = right(
      UserEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: 'Alex Johnson',
        email: email,
      ),
    );

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> signUp(String name, String email, String password) async {
    emit(const AuthLoading());
    await Future<void>.delayed(const Duration(seconds: 1));

    final Either<Failure, UserEntity> result = right(
      UserEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
      ),
    );

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  void signOut() {
    emit(const AuthInitial());
  }
}
