import 'package:flutter/material.dart';
import 'package:flutter_application_1/Providers/Cartprovider.dart';
import 'package:flutter_application_1/Providers/ProductProvider.dart';
import 'package:flutter_application_1/Providers/RegestraionProvider.dart';
import 'package:provider/provider.dart';

class customcard extends StatelessWidget {
  const customcard({super.key, required this.PRODUCTS, required this.index});
  final List PRODUCTS;
  final int index;

  @override
  Widget build(BuildContext context) {
    var AuthProvider = Provider.of<Regestraionprovider>(context);
    var productsprovider = Provider.of<Productprovider>(context);
    var cartpr = Provider.of<Cartprovider>(context);

    var ppp = cartpr.cartmodel?.producst;
    bool isherr = (ppp ?? []).any((u) => u["id"] == PRODUCTS[index]["id"]);

    return Expanded(
      child: Card(
        color: Colors.amber,
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("${PRODUCTS[index]["name"]}"),
            Text("${PRODUCTS[index]["id"]}"),
            Text("${PRODUCTS[index]["price"]}"),

            ElevatedButton(
              onPressed: () async {
                !isherr
                    ? await cartpr.adddcart(
                        AuthProvider.regestraionmodel!.userId,
                        PRODUCTS[index]["id"],
                      )
                    : await cartpr.removeee(
                        AuthProvider.regestraionmodel!.userId,
                        PRODUCTS[index]["id"],
                      );
              },
              style: ElevatedButton.styleFrom(backgroundColor: isherr ? Colors.amber : Colors.teal),
              child: Text(isherr ? "Added" : "Add to cart"),
            ),
          ],
        ),
      ),
    );
  }
}
