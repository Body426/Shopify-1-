import 'package:flutter/material.dart';
import 'package:flutter_application_1/Providers/Cartprovider.dart';
import 'package:flutter_application_1/Providers/RegestraionProvider.dart';
import 'package:provider/provider.dart';

class Cartpage extends StatelessWidget {
  const Cartpage({super.key});

  @override
  Widget build(BuildContext context) {
    var a = Provider.of<Cartprovider>(context);
    var userId = Provider.of<Regestraionprovider>(context).regestraionmodel!.userId;
    var products = a.cartmodel?.producst;

    if (products == null) {
      a.getcart(userId);
      return CircularProgressIndicator();
    }
    return Scaffold(
      appBar: AppBar(title: Text("Cart Page"), centerTitle: true, backgroundColor: Colors.teal),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) => Card(
                child: ListTile(
                  title: Text(products[index]["name"]),
                  subtitle: Text("\$${products[index]["price"]}"),
                  trailing: IconButton(
                    onPressed: () {
                      a.removeee(userId, products[index]["id"]);
                    },
                    icon: Icon(Icons.delete),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.teal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "\$ ${a.cartmodel?.totalPrice}",
                style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
