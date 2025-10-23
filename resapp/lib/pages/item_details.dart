import 'package:flutter/material.dart';
import 'package:resapp/pages/login_page.dart';



class ItemDetails extends StatefulWidget {
  const ItemDetails({super.key});

  @override
  State<ItemDetails> createState() => _ItemDetailsState();
}

class _ItemDetailsState extends State<ItemDetails> {
   bool _isHovered = false;
   bool isClick = false;
   void onSearch () {
    setState(() {
      isClick = !isClick;
    });
   }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar:  AppBar(
    backgroundColor: Colors.brown[100],
    elevation:0 ,
    centerTitle: true,
    title: isClick ? SizedBox(width: 500,child: TextField(),) : Text('S E A R C H   B A R')  
    ,
    actions: [
      IconButton(onPressed: onSearch, icon:Icon(isClick ? Icons.cancel : Icons.search) ),
      Padding(
      padding: const EdgeInsets.only(right: 35),
      child: IconButton(
        onPressed: () => {
       Navigator.of(context).push(MaterialPageRoute(builder: (context) => LoginPage())) } ,
         icon: Icon(Icons.login_rounded))
    )],
    ),
    //Body
     body:  Padding(
       padding: const EdgeInsets.all(15),
       child: Column(children: [
        Text('Hayat Dresses' , style: TextStyle(fontSize: 30)),
          MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          width: _isHovered ? 400 : 200, // grow on hover
          height: _isHovered ? 400 : 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            boxShadow: _isHovered
                ? [BoxShadow(color: Colors.black26, blurRadius: 15, spreadRadius: 3)]
                : [],
            image: DecorationImage(
              image: AssetImage("lib/myimages/aa.jpg"),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),

      
  
       ],),
     )

    );
  }
}