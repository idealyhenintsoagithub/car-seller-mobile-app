import 'package:ecommerce/product/bloc/product_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductByBrand extends StatelessWidget {
  const ProductByBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        return switch (state) {
          ProductLoading() => CircularProgressIndicator(),
          ProductLoaded() => Text('loaded'),
          ProductFailure() => Text('product by brand error'),
        };
      },
    );
  }
}
