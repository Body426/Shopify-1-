import 'package:dio/dio.dart';
import 'package:flutter_application_1/Models/ProductsModel.dart';

class Productservice {
  static Dio dio = Dio();

  static Future<Productsmodel> Getallproducts() async {
    try {
      Response response = await dio.get("https://ecommerceflutter2.runasp.net/api/Product/all");
      return Productsmodel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
}
