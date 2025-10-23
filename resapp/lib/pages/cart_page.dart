import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resapp/components/myappbar.dart';
import 'package:resapp/models/cart.dart';
import 'package:resapp/models/dress.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  

  void removeButton (Dress dress) {
    Provider.of<Cart>(context , listen: false).removeItemFromCart(dress);

  }
  @override
  Widget build(BuildContext context) {
  
    return  Consumer<Cart>(builder: (context, value, child) => 

    Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Text('YOUR CART..........',style: TextStyle(fontSize: 30),),
                Image.asset('lib/myimages/cart.png',width: 100,height: 100,)
              ],
            ),
          ),
          Divider(),
          Expanded( 
            child: ListView.builder(
            itemCount: value.userCart.length,
            itemBuilder: (context , index) {
              Dress eachDress = value.userCart[index];
              return  Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ClipRRect(borderRadius: BorderRadiusGeometry.only(topLeft: Radius.circular(25),bottomRight: Radius.circular(25)),
                          child: Image.asset(eachDress.imagePath,width: 150,height: 150)),
                        Text(eachDress.disc),
                        Text(eachDress.price),
                        IconButton(onPressed: () => removeButton(eachDress), icon: Icon(Icons.cancel)),
                    ],),
                    Divider()
                  ],
                ),
              );
            })),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(decoration: BoxDecoration(color: Colors.green[100],borderRadius: BorderRadius.circular(15)),
              padding: EdgeInsets.all(24),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                Text('Total Price' , style: TextStyle(fontSize: 25),),
                Text("${value.calculateTotal()}  OMR",style: TextStyle(fontSize: 25),)
                ],)
                         ),
            )
        ],
      )

    )
    ,);
  }
}
