import 'package:json_annotation/json_annotation.dart';

part 'chapter_model.g.dart';

@JsonSerializable()
class ChapterModel {
  final String id;
  final String bookId;
  final String title;
  final int chapterIndex;
  final String content;
  final DateTime? createTime;
  final int wordCount;
  final bool isVip;

  ChapterModel({
    required this.id,
    required this.bookId,
    required this.title,
    required this.chapterIndex,
    required this.content,
    this.createTime,
    required this.wordCount,
    required this.isVip,
  });

  factory ChapterModel.fromJson(Map<String, dynamic> json) =>
      _$ChapterModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChapterModelToJson(this);
}
