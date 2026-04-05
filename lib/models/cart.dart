import 'package:flutter/material.dart';

import 'book.dart';

class Cart extends ChangeNotifier {
  List<Book> bookShop = [
    Book(
      name: 'Ikigai',
      author: 'Héctor García and Francesc Miralles',
      imagePath: 'assets/kingdom.jpg',
      description: 'explores the Okinawan secret to a meaningful life',
      price: 23.44,
    ),

    Book(
      name: 'Ikigai',
      author: 'Héctor García and Francesc Miralles',
      imagePath: 'assets/prince.jpg',
      description: 'explores the Okinawan secret to a meaningful life',
      price: 23.44,
    ),

    Book(
      name: 'Ikigai',
      author: 'Héctor García and Francesc Miralles',
      imagePath: 'assets/star.jpg',
      description: 'explores the Okinawan secret to a meaningful life',
      price: 23.44,
    ),
  ];

  List<Book> userCart=[];

  List<Book> getUserCart(){
    return userCart;
  }

  List<Book> getBookList() {
  return bookShop;
}

  void addItemToCart(Book book){
    userCart.add(book);
    notifyListeners();
  }

  void removeItemFromCart(Book book){
    userCart.remove(book);
    notifyListeners();
  }
}
