import 'dart:developer';

import 'package:ecommerce/product/modele/product.dart';
import 'package:ecommerce/repository/product_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_state.dart';

part 'product_events.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc({required this.productRepository}) : super(ProductLoading()) {
    on<ProductStarted>(_onStared);
    on<LoadProductByBrandEvent>(_onLoadProductByBrand);
    on<GetProductDetailsEvent>(_getProductDetails);
  }

  ProductRepository productRepository;

  Future<void> _onStared(ProductEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoading());

    try {
      final products = await productRepository.loadProducts();
      emit(ProductLoaded(products));
    } catch (e) {
      inspect(e);
      emit(ProductFailure());
    }
  }

  Future<void> _onLoadProductByBrand(
    LoadProductByBrandEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());

    try {
      final products = await productRepository.loadProductByBrand(
        event.brandName,
      );
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductFailure());
    }
  }

  Future<void> _getProductDetails(
    GetProductDetailsEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());

    try {
      final product = await productRepository.getProductDetails(
        event.productId,
      );

      emit(ProductLoaded([product]));
    } catch (e) {
      emit(ProductFailure());
    }
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    print('Product bloc have errors');
    print('$error, $stackTrace');
    super.onError(error, stackTrace);
  }
}
