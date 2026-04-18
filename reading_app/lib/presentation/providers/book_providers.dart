import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reading_app/data/datasources/remote/book_api_service.dart';
import 'package:reading_app/data/datasources/remote/dio_client.dart';
import 'package:reading_app/data/models/book_model.dart';
import 'package:reading_app/data/models/chapter_model.dart';
import 'package:reading_app/data/models/category_model.dart';
import 'package:reading_app/data/repositories/book_repository_impl.dart';
import 'package:reading_app/domain/repositories/book_repository.dart';

final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient();
});

final bookApiServiceProvider = Provider<BookApiService>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return BookApiService(dioClient);
});

final bookRepositoryProvider = Provider<BookRepository>((ref) {
  final apiService = ref.watch(bookApiServiceProvider);
  return BookRepositoryImpl(apiService);
});

final recommendBooksProvider = FutureProvider<List<BookModel>>((ref) async {
  final repository = ref.watch(bookRepositoryProvider);
  return await repository.getRecommendBooks();
});

final hotBooksProvider = FutureProvider.family<List<BookModel>, int>((ref, page) async {
  final repository = ref.watch(bookRepositoryProvider);
  return await repository.getHotBooks(page: page);
});

final newBooksProvider = FutureProvider.family<List<BookModel>, int>((ref, page) async {
  final repository = ref.watch(bookRepositoryProvider);
  return await repository.getNewBooks(page: page);
});

final bookDetailProvider = FutureProvider.family<BookModel, String>((ref, bookId) async {
  final repository = ref.watch(bookRepositoryProvider);
  return await repository.getBookDetail(bookId);
});

final categoriesProvider = FutureProvider<List<CategoryModel>>((ref) async {
  final repository = ref.watch(bookRepositoryProvider);
  return await repository.getCategories();
});

final categoryBooksProvider = FutureProvider.family<List<BookModel>, (String, int)>(
  (ref, params) async {
    final repository = ref.watch(bookRepositoryProvider);
    return await repository.getBooksByCategory(params.$1, page: params.$2);
  },
);

final searchBooksProvider = FutureProvider.family<List<BookModel>, (String, int)>(
  (ref, params) async {
    final repository = ref.watch(bookRepositoryProvider);
    return await repository.searchBooks(params.$1, page: params.$2);
  },
);

final chaptersProvider = FutureProvider.family<List<ChapterModel>, String>((ref, bookId) async {
  final repository = ref.watch(bookRepositoryProvider);
  return await repository.getChapters(bookId);
});

final chapterContentProvider = FutureProvider.family<ChapterModel, String>((ref, chapterId) async {
  final repository = ref.watch(bookRepositoryProvider);
  return await repository.getChapterContent(chapterId);
});
