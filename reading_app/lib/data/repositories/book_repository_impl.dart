import 'package:reading_app/data/datasources/remote/book_api_service.dart';
import 'package:reading_app/data/models/book_model.dart';
import 'package:reading_app/data/models/chapter_model.dart';
import 'package:reading_app/data/models/category_model.dart';
import 'package:reading_app/domain/repositories/book_repository.dart';

class BookRepositoryImpl implements BookRepository {
  final BookApiService _apiService;

  BookRepositoryImpl(this._apiService);

  @override
  Future<List<BookModel>> getRecommendBooks() async {
    return await _apiService.getRecommendBooks();
  }

  @override
  Future<List<BookModel>> getHotBooks({int page = 1, int limit = 20}) async {
    return await _apiService.getHotBooks(page: page, limit: limit);
  }

  @override
  Future<List<BookModel>> getNewBooks({int page = 1, int limit = 20}) async {
    return await _apiService.getNewBooks(page: page, limit: limit);
  }

  @override
  Future<BookModel> getBookDetail(String bookId) async {
    return await _apiService.getBookDetail(bookId);
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    return await _apiService.getCategories();
  }

  @override
  Future<List<BookModel>> getBooksByCategory(
    String categoryId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await _apiService.getBooksByCategory(
      categoryId,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<List<BookModel>> searchBooks(
    String keyword, {
    int page = 1,
    int limit = 20,
  }) async {
    return await _apiService.searchBooks(
      keyword,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<List<ChapterModel>> getChapters(String bookId) async {
    return await _apiService.getChapters(bookId);
  }

  @override
  Future<ChapterModel> getChapterContent(String chapterId) async {
    return await _apiService.getChapterContent(chapterId);
  }
}
