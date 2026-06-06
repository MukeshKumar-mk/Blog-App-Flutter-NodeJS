import 'package:blog_app/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:blog_app/features/blog/presentation/bloc/blog_cubit.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory<AuthCubit>(AuthCubit.new);
  sl.registerFactory<BlogCubit>(BlogCubit.new);
}
