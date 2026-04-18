import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:reading_app/core/theme/app_theme.dart';
import 'package:reading_app/data/models/book_model.dart';
import 'package:reading_app/presentation/providers/book_providers.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final RefreshController _refreshController = RefreshController();
  String _searchKeyword = '';
  int _currentPage = 1;
  bool _hasMore = true;
  List<BookModel> _searchResults = [];

  @override
  void dispose() {
    _searchController.dispose();
    _refreshController.dispose();
    super.dispose();
  }

  void _search() {
    if (_searchController.text.isEmpty) return;
    setState(() {
      _searchKeyword = _searchController.text;
      _currentPage = 1;
      _searchResults = [];
      _hasMore = true;
    });
    _loadResults();
  }

  Future<void> _loadResults() async {
    if (!_hasMore) return;
    
    final result = await ref.watch(
      searchBooksProvider((_searchKeyword, _currentPage)).future,
    );
    
    setState(() {
      if (result.isEmpty) {
        _hasMore = false;
      } else {
        _searchResults.addAll(result);
        _currentPage++;
      }
    });
    
    _refreshController.loadComplete();
  }

  void _onRefresh() async {
    setState(() {
      _currentPage = 1;
      _searchResults = [];
      _hasMore = true;
    });
    await _loadResults();
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    await _loadResults();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _buildSearchField(),
        actions: [
          TextButton(
            onPressed: _search,
            child: const Text('搜索'),
          ),
        ],
      ),
      body: _searchKeyword.isEmpty
          ? _buildHistoryView()
          : _buildSearchResults(),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      decoration: InputDecoration(
        hintText: '搜索书名、作者',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _searchController.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _searchKeyword = '';
                    _searchResults = [];
                  });
                },
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Theme.of(context).scaffoldBackgroundColor,
        contentPadding: const EdgeInsets.symmetric(vertical: 0),
      ),
      onSubmitted: (_) => _search(),
      textInputAction: TextInputAction.search,
    );
  }

  Widget _buildHistoryView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search,
            size: 80,
            color: AppTheme.textHint,
          ),
          const SizedBox(height: 16),
          Text(
            '搜索你想看的小说',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.book_outlined,
              size: 80,
              color: AppTheme.textHint,
            ),
            const SizedBox(height: 16),
            Text(
              '未找到相关书籍',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return SmartRefresher(
      controller: _refreshController,
      onRefresh: _onRefresh,
      onLoading: _onLoading,
      enablePullUp: _hasMore,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _searchResults.length,
        separatorBuilder: (context, index) => const Divider(height: 16),
        itemBuilder: (context, index) {
          final book = _searchResults[index];
          return _buildBookItem(book);
        },
      ),
    );
  }

  Widget _buildBookItem(BookModel book) {
    return GestureDetector(
      onTap: () {
        context.go('/book/${book.id}');
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: CachedNetworkImage(
              imageUrl: book.cover,
              height: 100,
              width: 75,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                height: 100,
                width: 75,
                color: AppTheme.dividerColor,
                child: Icon(Icons.book, color: AppTheme.textHint),
              ),
              errorWidget: (context, url, error) => Container(
                height: 100,
                width: 75,
                color: AppTheme.dividerColor,
                child: Icon(Icons.broken_image, color: AppTheme.textHint),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  book.author,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  book.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.textHint,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 14,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '${book.rating}',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${book.wordCount ~/ 10000}万字',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textHint,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      book.status,
                      style: TextStyle(
                        fontSize: 12,
                        color: book.status == '连载中'
                            ? Colors.green
                            : AppTheme.textHint,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
