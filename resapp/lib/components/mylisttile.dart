import 'package:flutter/material.dart';

class Mylisttile extends StatelessWidget {
  final String text;
  final IconData? icon;
  final void  Function()? onTap;
  const Mylisttile({super.key , required this.icon , required this.onTap , required this.text});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ListTile(
      title: Text(text ,style: TextStyle(fontSize: 15),),
      leading: Icon(icon),
      ),
    );
  }
}