import 'package:ecommerce/brand/modele/brand.dart';
import 'package:ecommerce/config/route.dart';
import 'package:ecommerce/product/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_network/image_network.dart';

class BrandList extends StatelessWidget {
  const BrandList({super.key, required this.brands});

  final List<Brand> brands;

  @override
  Widget build(BuildContext context) {
    List<Widget> brandsWidget =
        brands
            .map(
              (Brand brand) => GestureDetector(
                onTap: () {
                  context.read<ProductBloc>().add(
                    LoadProductByBrandEvent(brand.name),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  margin: EdgeInsets.all(8.0),
                  padding: EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: 50,
                    height: 50,
                    child: IgnorePointer(
                      child: ImageNetwork(
                        image:
                            'http://localhost:8001/images/logos/original/${brand.logo}',
                        width: 50,
                        height: 50,
                        fitAndroidIos: BoxFit.contain,
                        fitWeb: BoxFitWeb.contain,
                      ),
                    ),
                  ),
                ),
              ),
            )
            .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tout les marques',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  context.go((brandsRoute));
                },
                child: Text(
                  'Voir tout',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: Theme.of(context).colorScheme.tertiary,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 100,
          child: ListView(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            children: [...brandsWidget],
          ),
        ),
      ],
    );
  }
}
