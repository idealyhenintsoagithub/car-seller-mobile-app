import 'package:ecommerce/brand/bloc/brand_bloc.dart';
import 'package:ecommerce/brand/views/brand_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BrandView extends StatelessWidget {
  const BrandView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BrandBloc, BrandState>(
      builder: (context, state) {
        return switch (state) {
          BrandLoading() => Center(child: CircularProgressIndicator()),
          BrandLoaded() => BrandList(brands: state.allBrands),
          BrandError() => Text('Brand loading errors'),
        };
      },
    );
  }
}
