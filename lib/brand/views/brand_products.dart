import 'package:ecommerce/brand/bloc/brand_bloc.dart';
import 'package:ecommerce/config/route.dart';
import 'package:ecommerce/product/product.dart';
import 'package:ecommerce/widgets/product_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_network/image_network.dart';

class BrandProducts extends StatefulWidget {
  const BrandProducts({super.key, required this.brand});

  final String brand;

  @override
  State<BrandProducts> createState() => _BrandProductsState();
}

class _BrandProductsState extends State<BrandProducts> {
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(LoadProductByBrandEvent(widget.brand));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.brand,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.tertiary,
              ),
            );
          }

          if (state is ProductLoaded) {
            final List<Product> products = state.products;
            final carGenders = products.map((car) => car.gender).toSet();
            final List<Map<String, dynamic>> productFiltered =
                carGenders
                    .map(
                      (gender) => {
                        "gender": gender.toString(),
                        "cars":
                            products
                                .where((car) => car.gender == gender)
                                .toList(),
                      },
                    )
                    .toList();

            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                var item = index < products.length ? products[index] : null;

                if (item != null) {
                  final List<Product> products = item;
                  final List<Widget> carDetail =
                      products
                          .map(
                            (product) => ProductPresentation(product: product),
                          )
                          .toList();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['gender'].toString(),
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.width / 1,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [...carDetail],
                        ),
                      ),
                    ],
                  );
                }
              },
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}
