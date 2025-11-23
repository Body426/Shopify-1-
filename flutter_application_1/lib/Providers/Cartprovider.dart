import 'package:flutter/material.dart';
import 'package:flutter_application_1/Models/CartModel.dart';
import 'package:flutter_application_1/Services/Cartservices.dart';

class Cartprovider extends ChangeNotifier {
  Cartmodel? cartmodel;

  Future getcart(int id) async {
    cartmodel = await Cartservices.GetCartu(id);
    notifyListeners();
  }

  Future adddcart(int id, int prod) async {
    await Cartservices.AddToCart(id, prod);
    getcart(id);
  }

  Future removeee(int id, int prod) async {
    await Cartservices.Removee(id, prod);
    getcart(id);
  }
}
