import 'package:flutter/material.dart';
import 'package:resapp/components/mylisttile.dart';
import 'package:resapp/pages/login_page.dart';

class Mydrawer extends StatelessWidget {
   const Mydrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Drawer(
       backgroundColor: Colors.brown[200],
     child: Column(children: [
   
   
      DrawerHeader(child: Image.asset('lib/myimages/logo.png')),

      Mylisttile(icon: Icons.favorite_border, onTap: () {}, text:'D E S I G N E R S' ),
     
      ListTile(
          title: Text('A B O U T' ,style: TextStyle(fontSize: 15) ),
          leading: Icon(Icons.person_search_sharp),
      ),
       ListTile(
          title: Text('O F F E R S ' ,style: TextStyle(fontSize: 15) ),
          leading: Icon(Icons.money_off_csred_rounded),
      ),
       ListTile(
          title: Text('S H O P ' ,style: TextStyle(fontSize: 15)),
          leading: Icon(Icons.store),
      ),
      Mylisttile(icon: Icons.login, 
      onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));}, 
      text: 'L O G I N' ),
         ],),
    );
  }
}