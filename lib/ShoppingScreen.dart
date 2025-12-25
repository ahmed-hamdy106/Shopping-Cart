import 'package:flutter/material.dart';
class ShoppingScreen extends StatelessWidget {
  final List<String> selectedProduct;
  ShoppingScreen( {super.key, required this.selectedProduct});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cart",
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 30,
              fontStyle: FontStyle.italic),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.yellow,
      body: ListView.builder(
        itemCount: selectedProduct.length,
        itemBuilder: (context, index) {
          return ListTile(
                title: Text(selectedProduct[index]),

              );
          },
      ),

    );
  }
}
