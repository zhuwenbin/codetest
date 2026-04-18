import 'package:reading_app/data/models/book_model.dart';
import 'package:reading_app/data/models/chapter_model.dart';
import 'package:reading_app/data/models/category_model.dart';

abstract class BookRepository {
  Future<List<BookModel>> getRecommendBooks();
  
  Future<List<BookModel>> getHotBooks({int page = 1, int limit = 20});
  
  Future<List<BookModel>> getNewBooks({int page = 1, int limit = 20});
  
  Future<BookModel> getBookDetail(String bookId);
  
  Future<List<CategoryModel>> getCategories();
  
  Future<List<BookModel>> getBooksByCategory(
    String categoryId, {
    int page = 1,
    int limit = 20,
  });
  
  Future<List<BookModel>> searchBooks(
    String keyword, {
    int page = 1,
    int limit = 20,
  });
  
  Future<List<ChapterModel>> getChapters(String bookId);
  
  Future<ChapterModel> getChapterContent(String chapterId);
}
