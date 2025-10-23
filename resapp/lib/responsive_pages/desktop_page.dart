import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resapp/components/myappbar.dart';
import 'package:resapp/components/mydrawer.dart';
import 'package:resapp/models/cart.dart';
import 'package:resapp/models/dress.dart';
import 'package:resapp/pages/cart_page.dart';
import 'package:resapp/pages/fav_page.dart';
import 'package:resapp/pages/item_details.dart';




class DesktopPage extends StatefulWidget {
  const DesktopPage({super.key});

  @override
  State<DesktopPage> createState() => _DesktopPageState();
}

class _DesktopPageState extends State<DesktopPage> {

  bool isClicked = false;


  void addFav(Dress dress) {
    Provider.of<Cart>(context , listen: false).addToFav(dress);
    setState(() {
      isClicked = !isClicked;
    });
  }

    //add item to cart
  void addToCart(Dress dress){
    Provider.of<Cart>(context, listen: false).addItemToCart(dress);
    
  //let them know it"s successfully added to cart
    showDialog(context: context, builder: (context) => 
    Column( mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AlertDialog(title: Text('successfully added to cart' , style: TextStyle(fontSize: 17.5,color: Colors.white),),
        backgroundColor: Colors.grey[500],
        titlePadding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
        ElevatedButton(
         style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[500], 
        foregroundColor: Colors.white,     
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
         borderRadius: BorderRadius.circular(12),
                   ), ), 
              onPressed: () {Navigator.of(context).push(MaterialPageRoute(builder: (context) => CartPage())); }
        ,      child: Text('Go to your cart'))
      ],
    ));
  }
  
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return  Consumer<Cart> (builder: (context, value, child) => 
      Scaffold(
      backgroundColor: Colors.white,
      drawer: Mydrawer(),
      floatingActionButton: FloatingActionButton(
       onPressed: () {Navigator.of(context).push(MaterialPageRoute(builder: (context) => FavPage()));}
       ,backgroundColor: Colors.red[100],
       child: Icon(Icons.favorite ,color: Colors.red[400])),
      body:  
          ListView(
            scrollDirection: Axis.vertical,
           
            children:[
              Container(height: size.height,width: size.width,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('lib/myimages/ph3.jpeg'),
                fit: BoxFit.cover,
                opacity: 0.3)
            ),
            child: Column(
              children: [
                Myappbar(),
                Row(children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 250),
                    child: Container(
                      decoration: BoxDecoration(color: Colors.brown[200]),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text('Welcome to our fashion store' , 
                        style: TextStyle(fontSize: 45) ),
                      )),
                  ),
                ],),
              ],
            ),
                      ),
            SizedBox(height: 40,),         
            Container(height: size.height,width: size.width,
              decoration: BoxDecoration(color: Colors.white),
              child: Column(mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Divider(),
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Text('O U R   C A T E G O R I E S ',
                    style: TextStyle(fontSize: 40),),
                  ),         
                  Divider(),
                  SizedBox(height: 40), 

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                  
                    Container(width: 300,height: 300,
                      decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('lib/myimages/bbbb.jpg'),
                        fit: BoxFit.cover,
                        opacity: 1 )
                    ),
                    child: Column(mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(width: 300,height: 60,
                          decoration: BoxDecoration(color:const Color.fromARGB(73, 121, 85, 72)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 80,vertical: 10),
                            child: Text('A B A Y A ' , 
                            style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.black),),
                          ),
                        )],),),
                  
                    
                     GestureDetector(
                      onTap: () { Navigator.of(context).push(MaterialPageRoute(builder: (context) => ItemDetails())); },
                       child: Container(width: 300,height: 300,
                         decoration: BoxDecoration(
                         image: DecorationImage(
                           image: AssetImage('lib/myimages/pict.jpg'),
                           fit: BoxFit.cover,
                           )
                       ),
                            child: Column(mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(width: 300,height: 60,
                                  decoration: BoxDecoration(color:const Color.fromARGB(106, 121, 85, 72)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 70,vertical: 10),
                                    child: Text('D R E S S E S ' , 
                                    style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.black),),
                                  ),
                                ),
                              ],
                            ),),
                     ),
                                  
                      Container(width: 300,height: 300,
                        decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('lib/myimages/bags2.jpg'),
                          fit: BoxFit.cover,
                          opacity: 1 )
                      ),
                      child: Column(mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(width: 300,height: 60,
                            decoration: BoxDecoration(color:const Color.fromARGB(106, 121, 85, 72)),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 100,vertical: 5),
                              child: Text('B A G S' , 
                              style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.black),),
                            ),
                          ),
                        ],
                      ),),
                     
                       Container(width: 300,height: 300,
                         decoration: BoxDecoration(
                         image: DecorationImage(
                           image: AssetImage('lib/myimages/c.jpg'),
                           fit: BoxFit.cover,
                           opacity: 1 )
                       ),
                       child: Column(mainAxisAlignment: MainAxisAlignment.end,
                         children: [
                           Container(width: 300,height: 60,
                            decoration: BoxDecoration(color:const Color.fromARGB(106, 121, 85, 72)),
                             child: Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 100,vertical: 5),
                               child: Text('K I D S' , 
                               style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.black),),
                             ),
                           ),
                         ],
                       ),),
                                       
                  ],),

                  SizedBox(height: 40,), 
                  Divider(),

                  Padding(
                 padding: const EdgeInsets.all(15),
                 child: Text('S U M M E R   C O L L E C T I O N ',
                 style: TextStyle(fontSize: 40),),
               ),    
                
               Divider() ,
              


                 
                          ],

                        ),),

        
           Expanded(
             child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
             shrinkWrap: true,
            itemCount: value.dressShop.length ,
            itemBuilder: (context , index) {  
              Dress eachDress = value.dressShop[index];
                        return 
        Padding(
          padding: const EdgeInsets.all(18),
          child: 
          Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [
             Image.asset(eachDress.imagePath , width: 300,height: 300,),
              Text(eachDress.disc , style: TextStyle(fontSize: 15) ,),
              Text("${eachDress.price}  OMR", style: TextStyle(
                fontSize: 15 , color: Colors.grey[700],fontWeight: FontWeight.bold),),
                
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [ 
                      SizedBox(
                        width: 150,
                        height: 48,
                        child: ElevatedButton(
                         style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[500], 
                        foregroundColor: Colors.white,     
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(10),
                                   ),
                                 ), 
                         onPressed: () => addToCart(eachDress), 
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: 
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                           Text('add to cart'),
                           Icon(Icons.add)
                          ],),
                        )),
                                   ),
                     Container(
                      decoration: BoxDecoration(color: Colors.red[50],borderRadius: BorderRadius.circular(10)),
                      child: IconButton(
                        onPressed: () => addFav(eachDress), 
                        icon: Icon(isClicked ? Icons.favorite : Icons.favorite_border_rounded)))
                    ],
                  ),
                )
                          ],
                                            ),
                     );
                          }
                        ),
           )
        
               
               


            ]
          ),
      
    
      

    ));
  }
}