import 'package:ecommerce/product/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:image_network/image_network.dart';

class ProductList extends StatelessWidget {
  const ProductList({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    final carGenders = products.map((car) => car.gender).toSet();
    final List<Map<String, dynamic>> productFiltered =
        carGenders
            .map(
              (gender) => {
                "gender": gender.toString(),
                "cars": products.where((car) => car.gender == gender).toList(),
              },
            )
            .toList();

    if (products.isEmpty) {
      return SizedBox(
        height: MediaQuery.of(context).size.height / 2,
        child: Text('No product found for brand'),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: productFiltered.length,
      itemBuilder: (context, index) {
        final item = productFiltered[index];
        final List<Product> cars = item['cars'];
        final List<Widget> carDetail =
            cars
                .map(
                  (car) => SizedBox(
                    width: MediaQuery.of(context).size.width / 1.3,
                    child: Container(
                      margin: EdgeInsets.fromLTRB(0, 16.0, 16.0, 16.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(
                          color: Theme.of(context).colorScheme.secondary,
                          width: 2.0,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LayoutBuilder(
                            builder: (context, constraint) {
                              return ImageNetwork(
                                image:
                                    'http://localhost:8001/images/products/${car.image}',
                                height: 120,
                                width: constraint.maxWidth,
                                borderRadius: BorderRadius.circular(8.0),
                              );
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4.0),
                                  child: Text(
                                    car.title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall!
                                        .copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Text(
                                  car.description,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                Text(
                                  car.priceTtc.toString(),
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                .toList();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item['gender'].toString(),
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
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
      },
    );
  }
}
