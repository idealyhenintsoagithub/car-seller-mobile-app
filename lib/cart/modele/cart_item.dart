import 'package:ecommerce/product/modele/product.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_item.freezed.dart';
part 'cart_item.g.dart';

@Freezed()
abstract class CartItem with _$CartItem {
  const factory CartItem({
    required int id,
    required Product product,
    required int totalPrice,
  }) = _CartItem;

  factory CartItem.fromJson(Map<String, dynamic> json) =>
      _$CartItemFromJson(json);
}
