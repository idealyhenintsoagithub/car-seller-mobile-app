import 'package:ecommerce/cart/modele/cart_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart.freezed.dart';

part 'cart.g.dart';

@Freezed()
abstract class Cart with _$Cart {
  factory Cart({
    required int id,
    required List<CartItem> items,
    int? totalPrice,
  }) = _Cart;

  factory Cart.fromJson(Map<String, dynamic> json) => _$CartFromJson(json);
}
