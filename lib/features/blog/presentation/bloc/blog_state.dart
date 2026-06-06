import 'package:blog_app/features/blog/domain/entities/blog_entity.dart';
import 'package:equatable/equatable.dart';

abstract class BlogState extends Equatable {
  const BlogState();

  @override
  List<Object?> get props => [];
}

class BlogInitial extends BlogState {
  const BlogInitial();
}

class BlogLoading extends BlogState {
  const BlogLoading();
}

class BlogLoaded extends BlogState {
  final List<BlogEntity> blogs;

  const BlogLoaded(this.blogs);

  @override
  List<Object?> get props => [blogs];
}

class BlogError extends BlogState {
  final String message;

  const BlogError(this.message);

  @override
  List<Object?> get props => [message];
}

class BlogSubmitSuccess extends BlogState {
  const BlogSubmitSuccess();
}
