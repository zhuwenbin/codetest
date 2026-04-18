import 'package:json_annotation/json_annotation.dart';

part 'book_model.g.dart';

@JsonSerializable()
class BookModel {
  final String id;
  final String title;
  final String author;
  final String cover;
  final String description;
  final String category;
  final double rating;
  final int wordCount;
  final String status;
  final DateTime? updateTime;
  final int chapterCount;
  final String? lastChapter;

  BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.cover,
    required this.description,
    required this.category,
    required this.rating,
    required this.wordCount,
    required this.status,
    this.updateTime,
    required this.chapterCount,
    this.lastChapter,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookModelToJson(this);
}
