import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resapp/models/cart.dart';
import 'package:resapp/responsive_pages/desktop_page.dart';
import 'package:resapp/responsive_pages/layout_page.dart';
import 'package:resapp/responsive_pages/mobile_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // makes sure Flutter engine is ready

  await Firebase.initializeApp(
    options: FirebaseOptions(
    apiKey: "AIzaSyCc5ewF-TulxTEBoUl6A0Ysw-eiqGnKdOM", 
    appId: "1:1089117152949:web:fdb619ffb8db780b17c0fc",
     messagingSenderId: "1089117152949", 
     projectId: "resapp-822dc")
  ); // initialize Firebase
  

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider
    (create: (context) => Cart(),
    builder: (context, child) => 
      MaterialApp(
      theme: ThemeData(
     textTheme: GoogleFonts.courgetteTextTheme(
      Theme.of(context).textTheme,
    )
  ),
     debugShowCheckedModeBanner: false  ,
     home: LayoutPage(
     mobilePage: MobilePage(),
     desktopPage: DesktopPage(),
   )
 ));
    
    
    }}