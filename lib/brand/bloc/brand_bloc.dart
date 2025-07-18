import 'dart:developer';

import 'package:ecommerce/brand/modele/brand.dart';
import 'package:ecommerce/repository/brand_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'brand_event.dart';

part 'brand_state.dart';

class BrandBloc extends Bloc<BrandEvent, BrandState> {
  BrandBloc({required this.brandRepository}) : super(BrandLoading()) {
    on<BrandStarted>(onBrandStarted);
  }

  final BrandRepository brandRepository;

  Future<void> onBrandStarted(
    BrandEvent event,
    Emitter<BrandState> emit,
  ) async {
    try {
      print('Loading brand...');
      final List<Brand> brands = await brandRepository.loadCarBrand();
      inspect(brands);
      emit(BrandLoaded(brands));
    } catch (e) {
      emit(BrandError());
    }
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    print('Brand bloc have errors');
    print('$error, $stackTrace');
    super.onError(error, stackTrace);
  }
}
