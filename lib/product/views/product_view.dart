import 'package:ecommerce/brand/brand.dart';
import 'package:ecommerce/product/bloc/product_bloc.dart';
import 'package:ecommerce/product/views/product_list.dart';
import 'package:ecommerce/product/views/product_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductView extends StatelessWidget {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        return switch (state) {
          ProductLoading() => Center(child: CircularProgressIndicator()),
          ProductLoaded() => ListView(
            children: [
              SizedBox(height: 40),
              Text(
                'Trouver vôtre voiture parmis les choix interessant',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
              ),
              TextField(
                decoration: InputDecoration(border: OutlineInputBorder()),
              ),
              SizedBox(height: 40),
              ProductPresentation(),
              SizedBox(height: 20),
              BrandView(),
              SizedBox(height: 20),
              ProductList(products: state.products),
            ],
          ),
          ProductFailure() => Text(
            'Products failure',
            style: TextStyle(color: Colors.red),
          ),
        };
      },
    );
  }
}
