import 'dart:async';

import 'package:blog_app/core/router/app_router.dart';
import 'package:blog_app/core/theme/app_theme.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:blog_app/features/blog/presentation/bloc/blog_cubit.dart';
import 'package:blog_app/injection_container.dart' as sl;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await sl.init();
  runApp(const BlogApp());
}

class BlogApp extends StatefulWidget {
  const BlogApp({super.key});

  @override
  State<BlogApp> createState() => _BlogAppState();
}

class _BlogAppState extends State<BlogApp> {
  late final AuthCubit _authCubit;
  late final StreamSubscription<AuthState> _authSubscription;

  @override
  void initState() {
    super.initState();
    _authCubit = sl.sl<AuthCubit>();
    _authSubscription = _authCubit.stream.listen((state) {
      AppRouter.isLoggedIn = state is AuthAuthenticated;
      AppRouter.router.refresh();
    });
  }

  @override
  void dispose() {
    _authSubscription.cancel();
    _authCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>.value(value: _authCubit),
        BlocProvider<BlogCubit>(create: (_) => sl.sl<BlogCubit>()),
      ],
      child: MaterialApp.router(
        title: 'Blog App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
