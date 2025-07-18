import 'dart:convert';
import 'dart:developer';

import 'package:ecommerce/data_provider/data_provider.dart';
import 'package:ecommerce/product/modele/product.dart';

class ProductRepository {
  final List<Product> products = [];

  Future<List<Product>> loadProducts() async {
    final response = await getManyData('http://localhost:8001/api/products');
    final List data = jsonDecode(response.body)['hydra:member'];

    return data.map((e) => Product.fromJson(e)).toList();
  }

  Future<List<Product>> loadCarBrand() async {
    final response = await getManyData('http://localhost:8001/api/vendors');
    final List data = jsonDecode(response.body)['hydra:member'];

    return data.map((e) => Product.fromJson(e)).toList();
  }

  Future<List<Product>> loadProductByBrand(String brand) async {
    final response = await getManyData(
      'http://localhost:8001/api/products?brand.name=$brand',
    );
    final List data = jsonDecode(response.body)['hydra:member'];

    return data.map((e) => Product.fromJson(e)).toList();
  }
}
