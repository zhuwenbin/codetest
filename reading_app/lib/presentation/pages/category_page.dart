import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:reading_app/core/theme/app_theme.dart';
import 'package:reading_app/data/models/category_model.dart';
import 'package:reading_app/presentation/providers/book_providers.dart';

class CategoryPage extends ConsumerStatefulWidget {
  const CategoryPage({super.key});

  @override
  ConsumerState<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends ConsumerState<CategoryPage> {
  String? _selectedCategoryId;
  final RefreshController _refreshController = RefreshController();

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('分类'),
      ),
      body: categoriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('加载失败: $error'),
              TextButton(
                onPressed: () => ref.refresh(categoriesProvider),
                child: const Text('重试'),
              ),
            ],
          ),
        ),
        data: (categories) {
          if (categories.isEmpty) {
            return const Center(child: Text('暂无分类'));
          }
          
          _selectedCategoryId ??= categories.first.id;
          
          return Row(
            children: [
              _buildCategoryList(categories),
              Expanded(
                child: _buildCategoryBooks(),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCategoryList(List<CategoryModel> categories) {
    return Container(
      width: 100,
      color: Theme.of(context).scaffoldBackgroundColor,
      child: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = _selectedCategoryId == category.id;
          
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategoryId = category.id;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).cardColor
                    : Colors.transparent,
                border: Border(
                  left: BorderSide(
                    width: 3,
                    color: isSelected
                        ? AppTheme.primaryColor
                        : Colors.transparent,
                  ),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.category,
                    color: isSelected
                        ? AppTheme.primaryColor
                        : AppTheme.textSecondary,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category.name,
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected
                          ? AppTheme.textPrimary
                          : AppTheme.textSecondary,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryBooks() {
    if (_selectedCategoryId == null) {
      return const Center(child: Text('请选择分类'));
    }

    final booksAsync = ref.watch(categoryBooksProvider((_selectedCategoryId!, 1)));

    return SmartRefresher(
      controller: _refreshController,
      onRefresh: () async {
        ref.invalidate(categoryBooksProvider((_selectedCategoryId!, 1)));
        await Future.delayed(const Duration(seconds: 1));
        _refreshController.refreshCompleted();
      },
      child: booksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('加载失败: $error'),
              TextButton(
                onPressed: () {
                  ref.invalidate(categoryBooksProvider((_selectedCategoryId!, 1)));
                },
                child: const Text('重试'),
              ),
            ],
          ),
        ),
        data: (books) {
          if (books.isEmpty) {
            return const Center(child: Text('该分类暂无书籍'));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.55,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return GestureDetector(
                onTap: () {
                  context.go('/book/${book.id}');
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: CachedNetworkImage(
                        imageUrl: book.cover,
                        height: 120,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          height: 120,
                          color: AppTheme.dividerColor,
                          child: Icon(Icons.book, color: AppTheme.textHint),
                        ),
                        errorWidget: (context, url, error) => Container(
                          height: 120,
                          color: AppTheme.dividerColor,
                          child: Icon(Icons.broken_image, color: AppTheme.textHint),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      book.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        color: AppTheme.textHint,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
