import 'package:dio/dio.dart';
import 'package:flutter_application_1/Models/CartModel.dart';

class Cartservices {
  static Dio dio = Dio();

  static Future<Cartmodel> GetCartu(int id) async {
    Response res = await dio.get("https://ecommerceflutter2.runasp.net/api/Cart/$id");
    if (res.statusCode == 404) return Cartmodel.fromJson({"totalPrice": 0, "products": []});
    return Cartmodel.fromJson(res.data);
  }

  static Future AddToCart(int id, int productid) async {
    try {
      Response response = await dio.post(
        "https://ecommerceflutter2.runasp.net/api/Cart/$id/add-product",
        data: {"productId": productid},
      );
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  static Future Removee(int id, int productid) async {
    try {
      Response response = await dio.delete(
        "https://ecommerceflutter2.runasp.net/api/Cart/$id/remove-product",
        data: {"productId": productid},
      );
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
}
