import 'package:blog_app/core/constants/app_strings.dart';
import 'package:blog_app/core/theme/app_theme.dart';
import 'package:blog_app/features/blog/domain/entities/blog_entity.dart';
import 'package:blog_app/features/blog/presentation/bloc/blog_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlogDetailScreen extends StatelessWidget {
  const BlogDetailScreen({
    required this.blog,
    super.key,
  });

  final BlogEntity blog;

  @override
  Widget build(BuildContext context) {
    final String formattedDate = _formatDate(blog.createdAt);

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(
          blog.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            onPressed: () async {
              final bool? confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) {
                  return AlertDialog(
                    title: const Text(AppStrings.deleteBlog),
                    content: const Text(AppStrings.deleteBlogPrompt),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(dialogContext).pop(false),
                        child: const Text(AppStrings.cancel),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(dialogContext).pop(true),
                        child: const Text(AppStrings.delete),
                      ),
                    ],
                  );
                },
              );

              if (confirmed == true && context.mounted) {
                await context.read<BlogCubit>().deleteBlog(blog.id);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text(AppStrings.blogDeleted)),
                  );
                  Navigator.of(context).pop();
                }
              }
            },
            icon: const Icon(Icons.delete_outline),
            tooltip: AppStrings.deleteBlog,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              blog.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.person_outline,
                  size: 18,
                  color: AppColors.textGray,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${blog.authorName} • $formattedDate',
                    style: const TextStyle(
                      color: AppColors.textGray,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            Text(
              blog.content,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    const List<String> months = <String>[
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
