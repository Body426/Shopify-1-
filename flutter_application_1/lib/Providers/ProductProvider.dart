import 'package:flutter/material.dart';
import 'package:flutter_application_1/Models/ProductsModel.dart';
import 'package:flutter_application_1/Services/ProductService.dart';

class Productprovider extends ChangeNotifier {
  Productsmodel? productsmodel;

  Future Getallproducts() async {
    productsmodel = await Productservice.Getallproducts();
    notifyListeners();
  }
}
