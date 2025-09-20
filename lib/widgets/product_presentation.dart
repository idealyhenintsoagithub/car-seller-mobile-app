import 'package:ecommerce/config/route.dart';
import 'package:ecommerce/product/modele/product.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_network/image_network.dart';

class ProductPresentation extends StatelessWidget {
  const ProductPresentation({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        double height = 120;
        double width = constraint.maxWidth;

        if (constraint.maxWidth > 600) {
          height = 200;
          width = 300;
        }
        return GestureDetector(
          onTap: () {
            context.go(
              productDetailsRoute.replaceAll(
                ':productId',
                product.id.toString(),
              ),
            );
          },
          child: SizedBox(
            width: width,
            child: Container(
              margin: EdgeInsets.fromLTRB(0, 16.0, 16.0, 16.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline,
                  width: 1.0,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IgnorePointer(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: ImageNetwork(
                        image:
                            'http://localhost:8001/images/products/${product.image}',
                        height: height,
                        width: width,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4.0),
                          child: Text(
                            product.title,
                            style: Theme.of(context).textTheme.bodySmall!
                                .copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Text(
                          product.description,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Text(
                          product.priceTtc.toString(),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
