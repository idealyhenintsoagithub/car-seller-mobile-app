part of 'brand_bloc.dart';

sealed class BrandEvent {}

final class BrandStarted extends BrandEvent {}

final class GetAllBrandsEvent extends BrandEvent {}
