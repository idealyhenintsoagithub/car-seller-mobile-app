import 'package:ecommerce/brand/modele/brand.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';
part 'product.g.dart';

@Freezed()
abstract class Product with _$Product {
  const factory Product({
    required int id,
    required String title,
    required String description,
    required int priceTtc,
    required String image,
    required String gender,
    required Brand brand,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}
