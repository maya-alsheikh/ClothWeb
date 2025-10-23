import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resapp/models/cart.dart';
import 'package:resapp/models/dress.dart';

class FavPage extends StatefulWidget {
  const FavPage({super.key});

  @override
  State<FavPage> createState() => _FavPageState();
}

class _FavPageState extends State<FavPage> {

  void removeFav (Dress dress) {
    Provider.of<Cart>(context , listen: false).removeFromFav(dress);

  }
  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(builder: (context, value, child) => 
        Scaffold(
      appBar: AppBar(),
      body: Expanded(child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5),
        itemCount: value.userFav.length,
        itemBuilder: (context , index) {
          Dress eachDress = value.userFav[index];
          return
          Column(children: [
            Image.asset(eachDress.imagePath,width: 200,height: 200,),
            Text(eachDress.disc),
            IconButton(onPressed: () => removeFav(eachDress), icon: Icon(Icons.heart_broken_rounded),color: Colors.red,)
          ],);
        }
        )),
    )
    ,);





  }
}