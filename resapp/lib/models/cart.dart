import 'package:flutter/material.dart';
import 'dress.dart';


class Cart extends ChangeNotifier {
  final List<Dress> _shop = [
    Dress(imagePath: 'lib/myimages/a.jpg', price: '30.00 ' , disc: 'MAYA collections 2024-2025'),
    Dress(imagePath: 'lib/myimages/b.jpg', price: '25.00' , disc: 'MAYA collections 2024-2025'),
    Dress(imagePath: 'lib/myimages/cc.jpg', price: '30.00' , disc: 'MAYA collections 2024-2025'),
    Dress(imagePath: 'lib/myimages/aa.jpg', price: '25.00'  , disc: 'FASHION collections 2024-2025'),
    Dress(imagePath: 'lib/myimages/bb.jpg', price: '30.00'  , disc: 'FASHION collections 2024-2025'),
    Dress(imagePath: 'lib/myimages/bbb.jpg', price: '28.00' , disc: 'FASHION collections 2024-2025'),
    Dress(imagePath: 'lib/myimages/k.jpg', price: '29.00' , disc: 'MAYA collections 2024-2025'),
    Dress(imagePath: 'lib/myimages/kk.jpg', price: '54.00'  , disc: 'MAYA collections 2024-2025'),
    Dress(imagePath: 'lib/myimages/aaa.jpg', price: '35.00'  , disc: 'MAYA collections 2024-2025'),
  ];


  final List<Dress> _userCart = [];

  final List<Dress> _favorite = [];

  List<Dress> get dressShop => _shop;

  List<Dress> get userCart => _userCart;

  List<Dress> get userFav => _favorite;



  void addToFav (Dress dress){
    _favorite.add(dress);
    notifyListeners();
  }

  void removeFromFav (Dress dress){
  _favorite.remove(dress);
  notifyListeners();
}


  void addItemToCart (Dress dress) {
    _userCart.add(dress);
    notifyListeners();

  }

  void removeItemFromCart (Dress dress) {
    _userCart.remove(dress);
    notifyListeners();
  }

  String calculateTotal() {
    double totalPrice = 0 ;
    for (int i= 0; i < _userCart.length; i++){
      totalPrice += double.parse(_userCart[i].price);
    }
    return totalPrice.toStringAsFixed(2);
  }
 //cleaner way to calculat etotal price by map()
 // String calculateTotal() {
 // double totalPrice = _userCart.map((dress) => dress.price).reduce((a, b) => a + b);
 // return totalPrice.toStringAsFixed(2);

}