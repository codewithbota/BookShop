import 'package:assignment_2/models/cart.dart';
import 'package:flutter/material.dart';
import 'package:assignment_2/introduction.dart';
import 'package:provider/provider.dart';
import 'models/cart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create: (context)=> Cart(),
    builder: (context,child)=>const MaterialApp(
      
      debugShowCheckedModeBanner: false,  
      title: 'BookStore',
      home: IntroPage(),
    ));
  }
}