import 'package:assignment_2/models/book.dart';
import 'package:assignment_2/models/cart.dart';
import 'components/cart_item.dart';


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(builder: (context,value,child)=>Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('My Cart',
          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 24),),
        SizedBox(height: 20,),

        Expanded(child: ListView.builder(
          itemCount: value.getUserCart().length,
          itemBuilder:(context,index){
          Book individualBook=value.getUserCart()[index];
          return CartItem(book: individualBook);
          } ))
        ],
      ),));
  }
}
