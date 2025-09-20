import 'dart:developer';

import 'package:ecommerce/brand/brand.dart';
import 'package:ecommerce/product/bloc/product_bloc.dart';
import 'package:ecommerce/product/views/product_list.dart';
import 'package:ecommerce/product/views/product_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductView extends StatefulWidget {
  const ProductView({super.key});

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(ProductStarted());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Car-seller',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(fontStyle: FontStyle.italic),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notification_add_outlined),
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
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
              fillColor: Colors.grey[100],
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
                return Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.tertiary,
                  ),
                );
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
      ),
    );
  }
}
