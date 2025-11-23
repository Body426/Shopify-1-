import 'package:flutter/material.dart';
import 'package:flutter_application_1/Providers/Cartprovider.dart';
import 'package:flutter_application_1/Providers/ProductProvider.dart';
import 'package:flutter_application_1/Providers/RegestraionProvider.dart';
import 'package:flutter_application_1/Screens/LogIn.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Regestraionprovider()),
        ChangeNotifierProvider(create: (context) => Productprovider()),
        ChangeNotifierProvider(create: (context) => Cartprovider()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Login()),
    );
  }
}
