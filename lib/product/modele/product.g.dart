// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  gender: json['gender'] as String,
  priceTtc: (json['priceTtc'] as num).toInt(),
  description: json['description'] as String,
  type: json['type'] as String,
  image: json['image'] as String,
  brand: Brand.fromJson(json['brand'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'gender': instance.gender,
  'priceTtc': instance.priceTtc,
  'description': instance.description,
  'type': instance.type,
  'image': instance.image,
  'brand': instance.brand,
};
