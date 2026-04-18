// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookModel _$BookModelFromJson(Map<String, dynamic> json) => BookModel(
  id: json['id'] as String,
  title: json['title'] as String,
  author: json['author'] as String,
  cover: json['cover'] as String,
  description: json['description'] as String,
  category: json['category'] as String,
  rating: (json['rating'] as num).toDouble(),
  wordCount: (json['wordCount'] as num).toInt(),
  status: json['status'] as String,
  updateTime: json['updateTime'] == null
      ? null
      : DateTime.parse(json['updateTime'] as String),
  chapterCount: (json['chapterCount'] as num).toInt(),
  lastChapter: json['lastChapter'] as String?,
);

Map<String, dynamic> _$BookModelToJson(BookModel instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'author': instance.author,
  'cover': instance.cover,
  'description': instance.description,
  'category': instance.category,
  'rating': instance.rating,
  'wordCount': instance.wordCount,
  'status': instance.status,
  'updateTime': instance.updateTime?.toIso8601String(),
  'chapterCount': instance.chapterCount,
  'lastChapter': instance.lastChapter,
};
