import 'package:blog_app/core/constants/app_strings.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:blog_app/features/blog/presentation/bloc/blog_cubit.dart';
import 'package:blog_app/features/blog/presentation/bloc/blog_state.dart';
import 'package:blog_app/features/blog/presentation/widgets/blog_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BlogListingScreen extends StatefulWidget {
  const BlogListingScreen({super.key});

  @override
  State<BlogListingScreen> createState() => _BlogListingScreenState();
}

class _BlogListingScreenState extends State<BlogListingScreen> {
  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() => context.read<BlogCubit>().fetchBlogs());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appName),
        actions: [
          IconButton(
            onPressed: () {
              context.read<AuthCubit>().signOut();
              context.go('/');
            },
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: BlocBuilder<BlogCubit, BlogState>(
        builder: (context, state) {
          if (state is BlogLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is BlogError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  state.message,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          if (state is BlogLoaded) {
            if (state.blogs.isEmpty) {
              return const Center(
                child: Text(AppStrings.noBlogsYet),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
              itemCount: state.blogs.length,
              itemBuilder: (context, index) {
                return BlogCard(blog: state.blogs[index]);
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/add-blog'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
