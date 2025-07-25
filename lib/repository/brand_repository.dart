import 'dart:convert';
import 'dart:developer';

import 'package:ecommerce/brand/brand.dart';
import 'package:ecommerce/data_provider/data_provider.dart';

const url =
    'http://localhost:8001/api/brands?page=1&itemsPerPage=20&name%5B%5D=lamborgini&name%5B%5D=kia&name%5B%5D=Hyundai&name%5B%5D=tesla&name%5B%5D=Toyota&name%5B%5D=Mazda&name%5B%5D=Citro%C3%ABn&name%5B%5D=Mercedes-Benz&name%5B%5D=ford&name%5B%5D=Volkswagen&name%5B%5D=opel&name%5B%5D=volvo&name%5B%5D=suzuki&name%5B%5D=rover&name%5B%5D=Rolls-Royce&name%5B%5D=renault&name%5B%5D=Peugeot&name%5B%5D=Nissan&name%5B%5D=Ferrari&name%5B%5D=fiat&name%5B%5D=bmw';
const allBrandUrl = 'http://localhost:8001/api/brands';

class BrandRepository {
  final List<Brand> brands = [];

  Future<List<Brand>> loadCarBrand() async {
    final response = await getManyData(url);
    final List data = jsonDecode(response.body)['hydra:member'];

    final result = data.map((e) => Brand.fromJson(e)).toList();

    return result;
  }

  Future<List<Brand>> getAllBrands(String pageNumber) async {
    final response = await getManyData(
      '$allBrandUrl?page=$pageNumber&itemsPerPage=40',
    );
    final List data = jsonDecode(response.body)['hydra:member'];

    final result = data.map((e) => Brand.fromJson(e)).toList();

    return result;
  }
}
