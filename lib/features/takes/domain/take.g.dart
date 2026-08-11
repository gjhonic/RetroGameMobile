// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'take.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Take _$TakeFromJson(Map<String, dynamic> json) => _Take(
  id: (json['id'] as num).toInt(),
  text: json['text'] as String,
  createdAt: json['createdAt'] as String,
  author: TakeAuthor.fromJson(json['author'] as Map<String, dynamic>),
  game: TakeGameRef.fromJson(json['game'] as Map<String, dynamic>),
  likeCount: (json['likeCount'] as num).toInt(),
  dislikeCount: (json['dislikeCount'] as num).toInt(),
  commentCount: (json['commentCount'] as num).toInt(),
);

Map<String, dynamic> _$TakeToJson(_Take instance) => <String, dynamic>{
  'id': instance.id,
  'text': instance.text,
  'createdAt': instance.createdAt,
  'author': instance.author,
  'game': instance.game,
  'likeCount': instance.likeCount,
  'dislikeCount': instance.dislikeCount,
  'commentCount': instance.commentCount,
};
