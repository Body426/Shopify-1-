import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  CustomText({
    super.key,
    required this.controllerr,
    required this.iconz,
    required this.obsecure,
    required this.Label,
    required this.A,
  });
  final TextEditingController controllerr;
  final IconData iconz;
  final bool obsecure;
  final String Label;
  String? Function(String?) A;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controllerr,
      validator: A,
      obscureText: obsecure,
      decoration: InputDecoration(prefixIcon: Icon(iconz), label: Text(Label)),
    );
  }
}
