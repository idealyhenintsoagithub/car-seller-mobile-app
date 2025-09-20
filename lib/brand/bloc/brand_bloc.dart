import 'dart:developer';

import 'package:ecommerce/brand/modele/brand.dart';
import 'package:ecommerce/repository/brand_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'brand_event.dart';

part 'brand_state.dart';

class BrandBloc extends Bloc<BrandEvent, BrandState> {
  int _currentPage = 1;
  bool _isFetching = false;

  BrandBloc({required this.brandRepository}) : super(BrandLoading()) {
    on<BrandStarted>(_onBrandStarted);
    on<GetAllBrandsEvent>(_onGetAllBrands);
  }

  final BrandRepository brandRepository;

  Future<void> _onBrandStarted(
    BrandEvent event,
    Emitter<BrandState> emit,
  ) async {
    try {
      final List<Brand> brands = await brandRepository.loadCarBrand();
      emit(BrandLoaded(brands));
    } catch (e) {
      emit(BrandError());
    }
  }

  Future<void> _onGetAllBrands(
    GetAllBrandsEvent event,
    Emitter<BrandState> emit,
  ) async {
    if (_isFetching || state is! BrandLoaded) return;

    _isFetching = true;
    final currentState = state as BrandLoaded;
    try {
      final List<Brand> brands = await brandRepository.getAllBrands(
        _currentPage.toString(),
      );
      inspect(brands);
      final allBrands = [...currentState.allBrands, ...brands];
      emit(BrandLoaded(allBrands, hasMore: brands.length >= 40));
      _currentPage++;
    } catch (e) {
      emit(BrandError());
    }

    _isFetching = false;
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    print('Brand bloc have errors');
    print('$error, $stackTrace');
    super.onError(error, stackTrace);
  }
}
