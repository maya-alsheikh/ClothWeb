import 'package:flutter/material.dart';
import 'package:resapp/pages/cart_page.dart';

class Myappbar extends StatelessWidget  implements PreferredSizeWidget{
  const Myappbar({super.key});

  @override
  Widget build(BuildContext context) {
    return 
    AppBar(
   backgroundColor: Colors.transparent,
   elevation:0 ,
   actions: [
     Image.asset('lib/myimages/logo.png',width: 100,height: 50,)
     ,Padding(
     padding: const EdgeInsets.all(15),
     child: Icon(Icons.search,),
   ),Padding(
     padding: const EdgeInsets.only(right: 35),
     child: IconButton(  
       onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => CartPage()));} ,
        icon: Icon(Icons.shopping_cart))
   )],
   );
  }
  
  @override
 
  Size get preferredSize => throw UnimplementedError();
}