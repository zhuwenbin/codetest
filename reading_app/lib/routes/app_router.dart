import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reading_app/presentation/pages/book_detail_page.dart';
import 'package:reading_app/presentation/pages/category_page.dart';
import 'package:reading_app/presentation/pages/home_page.dart';
import 'package:reading_app/presentation/pages/reader_page.dart';
import 'package:reading_app/presentation/pages/search_page.dart';
import 'package:reading_app/presentation/pages/splash_page.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/search',
        name: 'search',
        builder: (context, state) => const SearchPage(),
      ),
      GoRoute(
        path: '/category',
        name: 'category',
        builder: (context, state) => const CategoryPage(),
      ),
      GoRoute(
        path: '/book/:bookId',
        name: 'book_detail',
        builder: (context, state) {
          final bookId = state.pathParameters['bookId']!;
          return BookDetailPage(bookId: bookId);
        },
      ),
      GoRoute(
        path: '/reader',
        name: 'reader',
        builder: (context, state) {
          final bookId = state.uri.queryParameters['bookId']!;
          final chapterId = state.uri.queryParameters['chapterId'];
          return ReaderPage(
            bookId: bookId,
            chapterId: chapterId,
          );
        },
      ),
    ],
  );
});
