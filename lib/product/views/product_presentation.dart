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
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias, // Ensures the image is
                child: Image(
                  image: AssetImage('images/725x408-Grand-Cherokee.jpg'),
                  height: 200,
                  width: constraint.maxWidth - 16,
                  fit: BoxFit.cover,
                ),
              ),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias, // Ensures the image is
                child: Image(
                  image: AssetImage('images/Toyota-GR86.jpeg'),
                  height: 200,
                  width: constraint.maxWidth - 16,
                  fit: BoxFit.cover,
                ),
              ),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias, // Ensures the image is
                child: Image(
                  image: AssetImage('images/060-ford-ranger-raptor.webp'),
                  height: 200,
                  width: constraint.maxWidth - 16,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
