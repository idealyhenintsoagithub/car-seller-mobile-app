import 'dart:developer';

import 'package:ecommerce/brand/modele/brand.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:image_network/image_network.dart';

class BrandList extends StatelessWidget {
  const BrandList({super.key, required this.brands});

  final List<Brand> brands;

  @override
  Widget build(BuildContext context) {
    inspect(brands);

    List<Widget> brandsWidget =
        brands
            .map(
              (Brand brand) => Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.secondary,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                margin: EdgeInsets.all(8.0),
                padding: EdgeInsets.all(8.0),
                child: SizedBox(
                  width: 50,
                  height: 50,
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
            )
            .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            'Tout les marques',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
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
