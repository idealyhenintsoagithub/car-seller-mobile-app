// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String,
  priceTtc: (json['priceTtc'] as num).toInt(),
  image: json['image'] as String,
  gender: json['gender'] as String,
  brand: Brand.fromJson(json['brand'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'priceTtc': instance.priceTtc,
  'image': instance.image,
  'gender': instance.gender,
  'brand': instance.brand,
};
