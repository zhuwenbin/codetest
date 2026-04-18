import 'package:reading_app/data/datasources/remote/dio_client.dart';
import 'package:reading_app/data/models/book_model.dart';
import 'package:reading_app/data/models/chapter_model.dart';
import 'package:reading_app/data/models/category_model.dart';
import 'package:reading_app/data/models/api_response.dart';

class BookApiService {
  final DioClient _dioClient;

  BookApiService(this._dioClient);

  Future<List<BookModel>> getRecommendBooks() async {
    final response = await _dioClient.get('/api/books/recommend');
    final apiResponse = ApiResponse<List<dynamic>>.fromJson(
      response.data,
      (json) => json as List<dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return apiResponse.data!
          .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    throw Exception(apiResponse.message);
  }

  Future<List<BookModel>> getHotBooks({int page = 1, int limit = 20}) async {
    final response = await _dioClient.get(
      '/api/books/hot',
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );
    final apiResponse = ApiResponse<List<dynamic>>.fromJson(
      response.data,
      (json) => json as List<dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return apiResponse.data!
          .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    throw Exception(apiResponse.message);
  }

  Future<List<BookModel>> getNewBooks({int page = 1, int limit = 20}) async {
    final response = await _dioClient.get(
      '/api/books/new',
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );
    final apiResponse = ApiResponse<List<dynamic>>.fromJson(
      response.data,
      (json) => json as List<dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return apiResponse.data!
          .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    throw Exception(apiResponse.message);
  }

  Future<BookModel> getBookDetail(String bookId) async {
    final response = await _dioClient.get('/api/books/$bookId');
    final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
      response.data,
      (json) => json as Map<String, dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return BookModel.fromJson(apiResponse.data!);
    }
    throw Exception(apiResponse.message);
  }

  Future<List<CategoryModel>> getCategories() async {
    final response = await _dioClient.get('/api/categories');
    final apiResponse = ApiResponse<List<dynamic>>.fromJson(
      response.data,
      (json) => json as List<dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return apiResponse.data!
          .map((json) => CategoryModel.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    throw Exception(apiResponse.message);
  }

  Future<List<BookModel>> getBooksByCategory(
    String categoryId, {
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _dioClient.get(
      '/api/categories/$categoryId/books',
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );
    final apiResponse = ApiResponse<List<dynamic>>.fromJson(
      response.data,
      (json) => json as List<dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return apiResponse.data!
          .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    throw Exception(apiResponse.message);
  }

  Future<List<BookModel>> searchBooks(
    String keyword, {
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _dioClient.get(
      '/api/books/search',
      queryParameters: {
        'keyword': keyword,
        'page': page,
        'limit': limit,
      },
    );
    final apiResponse = ApiResponse<List<dynamic>>.fromJson(
      response.data,
      (json) => json as List<dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return apiResponse.data!
          .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    throw Exception(apiResponse.message);
  }

  Future<List<ChapterModel>> getChapters(String bookId) async {
    final response = await _dioClient.get('/api/books/$bookId/chapters');
    final apiResponse = ApiResponse<List<dynamic>>.fromJson(
      response.data,
      (json) => json as List<dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return apiResponse.data!
          .map((json) => ChapterModel.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    throw Exception(apiResponse.message);
  }

  Future<ChapterModel> getChapterContent(String chapterId) async {
    final response = await _dioClient.get('/api/chapters/$chapterId');
    final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
      response.data,
      (json) => json as Map<String, dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return ChapterModel.fromJson(apiResponse.data!);
    }
    throw Exception(apiResponse.message);
  }
}
