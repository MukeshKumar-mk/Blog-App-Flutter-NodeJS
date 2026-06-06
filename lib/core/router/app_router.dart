import 'package:blog_app/features/auth/presentation/screens/login_screen.dart';
import 'package:blog_app/features/auth/presentation/screens/signup_screen.dart';
import 'package:blog_app/features/blog/domain/entities/blog_entity.dart';
import 'package:blog_app/features/blog/presentation/screens/add_blog_screen.dart';
import 'package:blog_app/features/blog/presentation/screens/blog_detail_screen.dart';
import 'package:blog_app/features/blog/presentation/screens/blog_listing_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static bool isLoggedIn = false;

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final String location = state.matchedLocation;
      if (!isLoggedIn && location == '/blogs') {
        return '/';
      }
      if (!isLoggedIn &&
          (location == '/add-blog' || location == '/blog-detail')) {
        return '/';
      }
      if (isLoggedIn && (location == '/' || location == '/signup')) {
        return '/blogs';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/blogs',
        builder: (context, state) => const BlogListingScreen(),
      ),
      GoRoute(
        path: '/blog-detail',
        builder: (context, state) {
          final BlogEntity blog = state.extra! as BlogEntity;
          return BlogDetailScreen(blog: blog);
        },
      ),
      GoRoute(
        path: '/add-blog',
        builder: (context, state) => const AddBlogScreen(),
      ),
    ],
  );
}
