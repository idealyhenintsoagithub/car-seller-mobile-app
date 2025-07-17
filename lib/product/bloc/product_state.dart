part of 'product_bloc.dart';

@immutable
sealed class ProductState {
  const ProductState();
}

final class ProductLoading extends ProductState {
  List<dynamic> get data => [];
}

final class ProductLoaded extends ProductState {
  const ProductLoaded(this.products);

  final List<Product> products;

  List<Product> get data => products;
}

final class ProductFailure extends ProductState {
  const ProductFailure();
}
