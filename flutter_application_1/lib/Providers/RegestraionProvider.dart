import 'package:flutter/material.dart';
import 'package:flutter_application_1/Models/RegestraionModel.dart';
import 'package:flutter_application_1/Services/RegestrationServiece.dart';

class Regestraionprovider extends ChangeNotifier {
  Regestraionmodel? regestraionmodel;

  Future Signup({
    required String name,
    required String email,
    required String contact,
    required String password,
  }) async {
    regestraionmodel = await Regestrationserviece.Signup(
      name: name,
      email: email,
      contact: contact,
      password: password,
    );
    notifyListeners();
  }

  Future Login({required String email, required String password}) async {
    regestraionmodel = await Regestrationserviece.Login(email: email, password: password);
    notifyListeners();
  }
}
