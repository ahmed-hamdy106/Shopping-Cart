import 'package:flutter/material.dart';
import 'package:shopping_cart/ShoppingScreen.dart';
class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});
  @override
  _ProductsScreenState createState() => _ProductsScreenState();}
class _ProductsScreenState extends State<ProductsScreen> {
  final List<String> listImage = [
    "assets/image1.jpg", "assets/image2.jpeg", "assets/image3.jpeg", "assets/image4.jpeg", "assets/image5.jpeg", "assets/image6.jpeg",
    "assets/image7.jpeg", "assets/image8.jpeg", "assets/image9.jpeg", "assets/image10.jpeg", "assets/image11.jpeg", "assets/image12.jpeg",
    "assets/image1.jpg", "assets/image2.jpeg", "assets/image3.jpeg", "assets/image4.jpeg", "assets/image5.jpeg", "assets/image6.jpeg",
    "assets/image7.jpeg", "assets/image8.jpeg", "assets/image9.jpeg", "assets/image10.jpeg", "assets/image11.jpeg", "assets/image12.jpeg", "assets/image1.jpg", "assets/image2.jpeg", "assets/image3.jpeg", "assets/image4.jpeg", "assets/image5.jpeg", "assets/image6.jpeg",
    "assets/image7.jpeg", "assets/image8.jpeg", "assets/image9.jpeg", "assets/image10.jpeg", "assets/image11.jpeg", "assets/image12.jpeg"];
  final List<String> listName = [
    "Apple", "Banana", "Green Grapes", "Red Grapes", "Peach", "Orange", "Plum", "Cucumber", "Tomatoes", "Carrot", "Eggplant", "Potatoes",
    "Apple", "Banana", "Green Grapes", "Red Grapes", "Peach", "Orange", "Plum", "Cucumber", "Tomatoes", "Carrot", "Eggplant", "Potatoes", "Apple", "Banana", "Green Grapes", "Red Grapes", "Peach", "Orange", "Plum", "Cucumber", "Tomatoes", "Carrot", "Eggplant", "Potatoes",];
  final List<int> listPrice = [
    50, 20, 18, 25, 40, 15, 60, 12, 15, 20, 16, 30,
    50, 20, 18, 25, 40, 15, 60, 12, 15, 20, 16, 30,50, 20, 18, 25, 40, 15, 60, 12, 15, 20, 16, 30,];

  late List<bool> isTextButton;
  List <String> selectedProduct=[];
  @override
  void initState() {
    super.initState();
    isTextButton = List<bool>.filled(listName.length, true);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Products',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
        backgroundColor: Colors.yellow,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ShoppingScreen(selectedProduct:selectedProduct),
                ),
              );
            },
            icon: const Icon(Icons.shopping_cart),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: listName.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Image.asset(listImage[index], width: 80, height: 80),
            title: Text(listName[index],style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
            subtitle: Text('${listPrice[index]}',style: const TextStyle(fontWeight: FontWeight.normal,fontSize: 15),),
            trailing: isTextButton[index]
                ? TextButton(
                    onPressed: () {
                      setState(() {
                        isTextButton[index] = false;
                        selectedProduct.add(listName[index]);
                      });
                    },
                    child: const Text('Add'),
                  )
                : IconButton(
                    onPressed: () {
                      setState(() {
                        isTextButton[index] = true;
                        selectedProduct.remove(listName[index]);
                      });
                    },
                    icon: const Icon(Icons.check, color: Colors.green),
                  ),
          );
        },
      ),
    );
  }
}
