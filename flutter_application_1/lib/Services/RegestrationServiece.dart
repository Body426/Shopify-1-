import 'package:dio/dio.dart';
import 'package:flutter_application_1/Models/RegestraionModel.dart';

class Regestrationserviece {
  static Dio dio = Dio();
  static Future<Regestraionmodel> Signup({
    required String name,
    required String email,
    required String contact,
    required String password,
  }) async {
    Response response = await dio.post(
      "https://ecommerceflutter2.runasp.net/api/Customer/signup",

      data: {"name": name, "email": email, "password": password, "contact": contact},
    );
    if (response.statusCode == 201 || response.statusCode == 200) {
      return Regestraionmodel.fromjson(response.data);
    } else {
      throw Exception();
    }
  }

  static Future<Regestraionmodel> Login({required String email, required String password}) async {
    Response response = await dio.post(
      "https://ecommerceflutter2.runasp.net/api/Customer/login",
      data: {"password": password, "email": email},
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return Regestraionmodel.fromjson(response.data);
    } else {
      throw Exception();
    }
  }
}
