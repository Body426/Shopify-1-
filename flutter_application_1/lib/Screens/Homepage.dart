import 'package:flutter/material.dart';
import 'package:flutter_application_1/Providers/Cartprovider.dart';
import 'package:flutter_application_1/Providers/ProductProvider.dart';
import 'package:flutter_application_1/Providers/RegestraionProvider.dart';
import 'package:flutter_application_1/Screens/Cartpage.dart';
import 'package:flutter_application_1/Widgets/customcard.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});
  final searchcont = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var AuthProvider = Provider.of<Regestraionprovider>(context);
    var productsprovider = Provider.of<Productprovider>(context);
    var cartprov = Provider.of<Cartprovider>(context);
    var ppp = productsprovider.productsmodel?.Products;

    if (cartprov.cartmodel?.producst == null) {
      cartprov.getcart(AuthProvider.regestraionmodel!.userId);
    }

    if (ppp == null) {
      productsprovider.Getallproducts();
      return CircularProgressIndicator();
    }

    return Scaffold(
      appBar: AppBar(title: Text("Homepage"), centerTitle: true, backgroundColor: Colors.teal),

      body: Padding(
        padding: EdgeInsets.all(8),

        child: Column(
          children: [
            TextField(controller: searchcont),
            GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
              itemBuilder: (context, index) {
                return customcard(PRODUCTS: ppp, index: index);
              },
              itemCount: ppp.length,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => Cartpage()));
        },
        child: Icon(Icons.shopping_cart),
      ),
    );
  }
}
