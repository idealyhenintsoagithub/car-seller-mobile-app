part of 'brand_bloc.dart';

sealed class BrandState {
  const BrandState();
}

final class BrandLoading extends BrandState {
  const BrandLoading();

  List get data => [];
}

final class BrandLoaded extends BrandState {
  const BrandLoaded(this.brands);

  final List<Brand> brands;

  List<Brand> get allBrands => brands;
}

final class BrandError extends BrandState {
  const BrandError();
}
