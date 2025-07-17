import 'package:ecommerce/product/modele/product.dart';
import 'package:flutter/material.dart';
import 'package:image_network/image_network.dart';

class ProductPresentation extends StatelessWidget {
  const ProductPresentation({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        return SizedBox(
          height: 200,
          width: constraint.maxWidth - 16,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.0),
                  color: Colors.grey[300],
                ),
                margin: EdgeInsets.all(8.0),
                padding: EdgeInsets.all(8.0),
                child: Image(
                  image: AssetImage('images/acura.png'),
                  height: 200,
                  width: constraint.maxWidth - 16,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.0),
                  color: Colors.grey[300],
                ),
                margin: EdgeInsets.all(8.0),
                child: Image(
                  image: AssetImage('images/bmw_PNG99568.png'),
                  height: 200,
                  width: constraint.maxWidth - 16,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.0),
                  color: Colors.grey[300],
                ),
                margin: EdgeInsets.all(8.0),
                child: Image(
                  image: AssetImage('images/bmw_PNG995677.png'),
                  height: 200,
                  width: constraint.maxWidth - 16,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
