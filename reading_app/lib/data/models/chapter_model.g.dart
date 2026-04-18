// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chapter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChapterModel _$ChapterModelFromJson(Map<String, dynamic> json) => ChapterModel(
  id: json['id'] as String,
  bookId: json['bookId'] as String,
  title: json['title'] as String,
  chapterIndex: (json['chapterIndex'] as num).toInt(),
  content: json['content'] as String,
  createTime: json['createTime'] == null
      ? null
      : DateTime.parse(json['createTime'] as String),
  wordCount: (json['wordCount'] as num).toInt(),
  isVip: json['isVip'] as bool,
);

Map<String, dynamic> _$ChapterModelToJson(ChapterModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bookId': instance.bookId,
      'title': instance.title,
      'chapterIndex': instance.chapterIndex,
      'content': instance.content,
      'createTime': instance.createTime?.toIso8601String(),
      'wordCount': instance.wordCount,
      'isVip': instance.isVip,
    };
