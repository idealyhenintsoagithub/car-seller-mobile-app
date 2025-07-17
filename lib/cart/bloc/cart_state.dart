part of 'cart_bloc.dart';

sealed class CartState {
  const CartState();
}

final class CartLoading extends CartState {
  const CartLoading();

  List get data => [];
}

final class CartLoaded extends CartState {
  const CartLoaded(this.cart);

  final Cart cart;

  Cart get shoppingCart => cart;
}

final class CartError extends CartState {
  const CartError();
}
