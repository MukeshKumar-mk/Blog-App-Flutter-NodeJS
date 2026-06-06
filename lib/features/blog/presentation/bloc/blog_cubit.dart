import 'package:blog_app/core/errors/failures.dart';
import 'package:blog_app/features/blog/domain/entities/blog_entity.dart';
import 'package:blog_app/features/blog/presentation/bloc/blog_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlogCubit extends Cubit<BlogState> {
  BlogCubit() : super(const BlogInitial());

  final List<BlogEntity> _blogs = [];

  Future<void> fetchBlogs() async {
    emit(const BlogLoading());
    await Future<void>.delayed(const Duration(seconds: 1));

    if (_blogs.isEmpty) {
      _blogs.addAll(_dummyBlogs);
    }

    final Either<Failure, List<BlogEntity>> result = right(
      List<BlogEntity>.from(_blogs),
    );

    result.fold(
      (failure) => emit(BlogError(failure.message)),
      (blogs) => emit(BlogLoaded(blogs)),
    );
  }

  Future<void> addBlog(String title, String content) async {
    await Future<void>.delayed(const Duration(seconds: 1));

    final BlogEntity newBlog = BlogEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      content: content.trim(),
      authorName: 'You',
      createdAt: DateTime.now(),
    );

    _blogs.insert(0, newBlog);

    final Either<Failure, BlogEntity> result = right(newBlog);

    result.fold(
      (failure) => emit(BlogError(failure.message)),
      (_) {
        emit(const BlogSubmitSuccess());
        emit(BlogLoaded(List<BlogEntity>.from(_blogs)));
      },
    );
  }

  Future<void> deleteBlog(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _blogs.removeWhere((blog) => blog.id == id);
    emit(BlogLoaded(List<BlogEntity>.from(_blogs)));
  }

  List<BlogEntity> get _dummyBlogs => [
        BlogEntity(
          id: '1',
          title: 'Why Flutter Still Feels Great for Product Teams in 2026',
          content:
              'Flutter continues to be a strong option for teams that want one codebase across platforms without giving up polished user experiences. The tooling has matured, the ecosystem is stable, and the hot reload loop still makes UI work feel fast and creative. For small teams especially, that speed compounds into real product momentum.',
          authorName: 'Maya Chen',
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        BlogEntity(
          id: '2',
          title: 'Three Habits That Make Bloc Easier to Maintain',
          content:
              'Bloc becomes much easier to manage when state objects stay focused, events or method calls express intent clearly, and presentation widgets only react to the slices they need. When teams keep business rules out of the widget tree, features stay easier to test and refactor over time.',
          authorName: 'Daniel Brooks',
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
        BlogEntity(
          id: '3',
          title: 'Clean Architecture Without the Ceremony',
          content:
              'Clean Architecture works best when it creates boundaries that help a team think clearly instead of forcing extra layers everywhere. In a UI-only phase, you can still separate entities, presentation logic, and shared core concerns. That gives the app a shape that can grow naturally when repositories and remote data sources arrive later.',
          authorName: 'Sara Patel',
          createdAt: DateTime.now().subtract(const Duration(days: 4)),
        ),
        BlogEntity(
          id: '4',
          title: 'Writing Better Developer-Facing UI Copy',
          content:
              'Good UI copy reduces hesitation. Buttons should sound like actions, validation should explain what needs fixing, and empty states should feel helpful instead of flat. Small improvements in product language often make apps feel more trustworthy before a user even notices why.',
          authorName: 'Jordan Kim',
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
        ),
        BlogEntity(
          id: '5',
          title: 'The Quiet Power of Fast Mock Data',
          content:
              'Mock data is not just a placeholder. It helps teams validate spacing, hierarchy, and navigation before a backend is ready. Realistic content reveals problems that lorem ipsum hides, especially in blog apps where titles, previews, and body copy all need to hold up under real reading conditions.',
          authorName: 'Priya Singh',
          createdAt: DateTime.now().subtract(const Duration(days: 7)),
        ),
      ];
}
