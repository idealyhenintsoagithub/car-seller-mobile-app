// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Image _$ImageFromJson(Map<String, dynamic> json) => _Image(
  id: (json['id'] as num).toInt(),
  url: json['url'] as String,
  alt: json['alt'] as String,
);

Map<String, dynamic> _$ImageToJson(_Image instance) => <String, dynamic>{
  'id': instance.id,
  'url': instance.url,
  'alt': instance.alt,
};
