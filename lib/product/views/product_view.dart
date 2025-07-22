import 'dart:developer';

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
    return ListView(
      children: [
        SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            'Trouver vôtre voiture parmis les choix interessant',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search...',
            prefixIcon: Icon(Icons.search, color: Colors.grey),
            filled: true,
            fillColor: Colors.grey[200],
            contentPadding: EdgeInsets.symmetric(
              vertical: 8.0,
              horizontal: 8.0,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        SizedBox(height: 40),
        ProductPresentation(),
        SizedBox(height: 20),
        BrandView(),
        SizedBox(height: 20),
        BlocBuilder<ProductBloc, ProductState>(
          buildWhen: (previous, current) => current is ProductLoaded,
          builder: (context, state) {
            if (state is ProductLoading) {
              return Center(child: CircularProgressIndicator());
            }

            if (state is ProductLoaded) {
              return ProductList(products: state.products);
            }

            if (state is ProductFailure) {
              return Text(
                'Products failure',
                style: TextStyle(color: Colors.red),
              );
            }

            return SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
