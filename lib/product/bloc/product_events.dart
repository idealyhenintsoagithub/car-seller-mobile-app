part of 'product_bloc.dart';

sealed class ProductEvent {}

final class ProductStarted extends ProductEvent {}

final class ProductAddEvent extends ProductEvent {}

final class LoadProductByBrandEvent extends ProductEvent {
  final String brandName;

  LoadProductByBrandEvent(this.brandName);
}

final class GetProductDetailsEvent extends ProductEvent {
  final String productId;

  GetProductDetailsEvent(this.productId);
}
