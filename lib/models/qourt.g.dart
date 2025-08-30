// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qourt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Qourt _$QourtFromJson(Map<String, dynamic> json) => Qourt(
  id: (json['id'] as num).toInt(),
  quote: json['quote'] as String,
  author: json['author'] as String,
);

Map<String, dynamic> _$QourtToJson(Qourt instance) => <String, dynamic>{
  'id': instance.id,
  'quote': instance.quote,
  'author': instance.author,
};
