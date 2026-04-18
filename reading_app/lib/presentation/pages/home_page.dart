import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:reading_app/core/theme/app_theme.dart';
import 'package:reading_app/data/models/book_model.dart';
import 'package:reading_app/presentation/providers/book_providers.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _currentIndex = 0;
  final RefreshController _refreshController = RefreshController();

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  void _onRefresh() async {
    ref.invalidate(recommendBooksProvider);
    ref.invalidate(hotBooksProvider(1));
    ref.invalidate(newBooksProvider(1));
    await Future.delayed(const Duration(seconds: 1));
    _refreshController.refreshCompleted();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text('阅读APP'),
      actions: [
        IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {
            context.go('/search');
          },
        ),
      ],
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildBookshelfPage();
      case 1:
        return _buildDiscoverPage();
      case 2:
        return _buildRankingPage();
      case 3:
        return _buildProfilePage();
      default:
        return _buildBookshelfPage();
    }
  }

  Widget _buildBookshelfPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.book,
            size: 80,
            color: AppTheme.textHint,
          ),
          const SizedBox(height: 16),
          Text(
            '书空空如也',
            style: TextStyle(
              fontSize: 18,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '去发现页找些喜欢的书吧',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textHint,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscoverPage() {
    return SmartRefresher(
      controller: _refreshController,
      onRefresh: _onRefresh,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBanner(),
            const SizedBox(height: 24),
            _buildSectionTitle('精选推荐', onMore: () {}),
            const SizedBox(height: 12),
            _buildRecommendBooks(),
            const SizedBox(height: 24),
            _buildSectionTitle('热门榜单', onMore: () {}),
            const SizedBox(height: 12),
            _buildHotBooks(),
            const SizedBox(height: 24),
            _buildSectionTitle('新书速递', onMore: () {}),
            const SizedBox(height: 12),
            _buildNewBooks(),
          ],
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor,
            AppTheme.accentColor,
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 20,
            top: 30,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '新书首发',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '热门小说限时免费读',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.primaryColor,
                  ),
                  child: const Text('立即阅读'),
                ),
              ],
            ),
          ),
          Positioned(
            right: 20,
            bottom: 20,
            child: Icon(
              Icons.auto_stories,
              size: 100,
              color: Colors.white24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, {VoidCallback? onMore}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (onMore != null)
          TextButton(
            onPressed: onMore,
            child: const Text('更多'),
          ),
      ],
    );
  }

  Widget _buildRecommendBooks() {
    final recommendAsync = ref.watch(recommendBooksProvider);
    
    return recommendAsync.when(
      loading: () => SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => SizedBox(
        height: 200,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('加载失败'),
              TextButton(
                onPressed: () => ref.refresh(recommendBooksProvider),
                child: const Text('重试'),
              ),
            ],
          ),
        ),
      ),
      data: (books) {
        if (books.isEmpty) {
          return SizedBox(
            height: 200,
            child: Center(child: Text('暂无数据')),
          );
        }
        return SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            itemBuilder: (context, index) {
              return _buildBookCard(books[index]);
            },
          ),
        );
      },
    );
  }

  Widget _buildHotBooks() {
    final hotAsync = ref.watch(hotBooksProvider(1));
    
    return hotAsync.when(
      loading: () => SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => SizedBox(
        height: 200,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('加载失败'),
              TextButton(
                onPressed: () => ref.refresh(hotBooksProvider(1)),
                child: const Text('重试'),
              ),
            ],
          ),
        ),
      ),
      data: (books) {
        if (books.isEmpty) {
          return SizedBox(
            height: 200,
            child: Center(child: Text('暂无数据')),
          );
        }
        return SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            itemBuilder: (context, index) {
              return _buildBookCard(books[index]);
            },
          ),
        );
      },
    );
  }

  Widget _buildNewBooks() {
    final newAsync = ref.watch(newBooksProvider(1));
    
    return newAsync.when(
      loading: () => SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => SizedBox(
        height: 200,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('加载失败'),
              TextButton(
                onPressed: () => ref.refresh(newBooksProvider(1)),
                child: const Text('重试'),
              ),
            ],
          ),
        ),
      ),
      data: (books) {
        if (books.isEmpty) {
          return SizedBox(
            height: 200,
            child: Center(child: Text('暂无数据')),
          );
        }
        return SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            itemBuilder: (context, index) {
              return _buildBookCard(books[index]);
            },
          ),
        );
      },
    );
  }

  Widget _buildBookCard(BookModel book) {
    return GestureDetector(
      onTap: () {
        context.go('/book/${book.id}');
      },
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: book.cover,
                height: 160,
                width: 120,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  height: 160,
                  width: 120,
                  color: AppTheme.dividerColor,
                  child: Icon(Icons.book, color: AppTheme.textHint),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 160,
                  width: 120,
                  color: AppTheme.dividerColor,
                  child: Icon(Icons.broken_image, color: AppTheme.textHint),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              book.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              book.author,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRankingPage() {
    return Center(
      child: Text('排行榜页面'),
    );
  }

  Widget _buildProfilePage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: AppTheme.primaryColor,
            child: Icon(
              Icons.person,
              size: 50,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '未登录',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '登录后享受更多功能',
            style: TextStyle(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            child: const Text('立即登录'),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.collections_bookmark),
          label: '书架',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.explore),
          label: '发现',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bar_chart),
          label: '排行榜',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: '我的',
        ),
      ],
    );
  }
}
