import 'package:freezed_annotation/freezed_annotation.dart';

part 'brand.freezed.dart';

part 'brand.g.dart';

@Freezed()
abstract class Brand with _$Brand {
  factory Brand({required int id, required String name, required String logo}) =
      _Brand;

  factory Brand.fromJson(Map<String, dynamic> json) => _$BrandFromJson(json);
}
