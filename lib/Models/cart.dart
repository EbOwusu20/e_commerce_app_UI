import 'package:flutter/material.dart';

import 'shoe.dart';

class Cart extends ChangeNotifier {
  // List of shoes for sale;

  List<Shoe> shoeShop = [
    Shoe(
        name: 'Nice Air Max Sneaker',
        price: '\$255',
        description: '',
        imagePath: 'lib/images/Air Max.png'),
    Shoe(
        name: 'Gold Sneakers',
        price: '\$500',
        description: '',
        imagePath: 'lib/images/Gold Sneakers.png'),
    Shoe(
        name: 'Jordan 4',
        price: '\$450',
        description: '',
        imagePath: 'lib/images/Jordan.png'),
    Shoe(
        name: 'Nice Pink Air Max',
        price: '\$400',
        description: '',
        imagePath: 'lib/images/Pink Air max.png'),
    Shoe(
        name: 'White High Top',
        price: '\$350',
        description: '',
        imagePath: 'lib/images/White High Top.png'),
    Shoe(
        name: 'White Jordan',
        price: '\$500',
        description: '',
        imagePath: 'lib/images/White Jordan.png'),
  ];

  // List of items in the user cart;
  List<Shoe> userCart = [];

  // get list of shoes for sale;
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  // get cart;

  List<Shoe> getUserCart() {
    return userCart;
  }

  //  add items to cart;
  void addItemCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  // remove item from cart;
  void removeItemCart(Shoe shoe) {
    userCart.remove(shoe);
  }
}
