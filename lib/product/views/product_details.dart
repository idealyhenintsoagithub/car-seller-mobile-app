import 'package:ecommerce/config/route.dart';
import 'package:ecommerce/product/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_network/image_network.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key, required this.productId});

  final String productId;

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(GetProductDetailsEvent(widget.productId));
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height / 3;
    final width = MediaQuery.of(context).size.width - 16;
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (state is ProductLoaded) {
          final product = state.products[0];
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: () {
                  context.go(productRoute);
                },
                icon: Icon(Icons.arrow_back_ios, size: 16.0),
              ),
              title: Text(
                product.title,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 32),
                  ImageNetwork(
                    image:
                        'http://localhost:8001/images/products/${product.image}',
                    height: height,
                    width: width,
                    fitWeb: BoxFitWeb.fill,
                    fitAndroidIos: BoxFit.contain,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      'Description',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Text(
                      product.description,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (state is ProductFailure) {
          return Text('Product details failed ');
        }

        return SizedBox.shrink();
      },
    );
  }
}
