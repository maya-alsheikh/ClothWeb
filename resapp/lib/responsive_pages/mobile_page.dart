import 'package:flutter/material.dart';
import 'package:resapp/components/mydrawer.dart';

class MobilePage extends StatefulWidget {
  const MobilePage({super.key});

  @override
  State<MobilePage> createState() => _MobilePageState();
}

class _MobilePageState extends State<MobilePage> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
     backgroundColor: Colors.brown[100],
    //  appBar:Myappbar(),
     drawer: Mydrawer(),
     floatingActionButton: FloatingActionButton(
      onPressed: () {},
      backgroundColor: Colors.red[100],
      child: Icon(Icons.favorite ,color: Colors.red[400])),
         
     body: 
     ListView(
      scrollDirection: Axis.vertical,
       children:[ Container(height: size.height,width: size.width,
       decoration: BoxDecoration(
       image: DecorationImage(
         image: AssetImage('lib/myimages/ph3.jpeg'),
         fit: BoxFit.fitHeight,
         opacity: 0.3)
       ),
       child: Column(children: [
        
         Row(children: [
   Padding(
     padding: const EdgeInsets.only(top: 250),
     child: Container(
       decoration: BoxDecoration(color: Colors.brown[200]),
       child: Padding(
         padding: const EdgeInsets.all(15),
         child: Text('Welcome to our fashion store' , 
         style: TextStyle(fontSize: 25) ),
       )),
   ),
 ],),
       ],),
       ),]
     ),
     

    );
  }
}