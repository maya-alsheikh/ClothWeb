import 'package:flutter/material.dart';

class LayoutPage extends StatelessWidget {
  final Widget mobilePage;
  final Widget desktopPage;
  const LayoutPage({super.key , required this.mobilePage, required this.desktopPage});

  @override
  Widget build(BuildContext context) {
    return  LayoutBuilder(builder: (context , constraints) {
      if (constraints.maxWidth < 400){
        return mobilePage;  }
        else
         {return desktopPage;}

    });
  }
}