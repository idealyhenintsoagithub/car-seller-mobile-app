import 'package:ecommerce/cart/modele/cart.dart';

class CartRepository {
  Future<Cart> loadCart() async {
    return Cart(id: 1, items: [], totalPrice: 0);
  }
}
