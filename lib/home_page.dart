import 'package:assignment_2/cart_page.dart';
import 'package:assignment_2/components/bottom_nav_bar.dart';
import 'package:assignment_2/shop_page.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int selectedIndex = 0;
  void navigateBottomBar(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  final List<Widget> pages = [ShopPage(), CartPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        ),

    drawer: Drawer(
      backgroundColor: Colors.grey[900],
      child:Column(
        children: [
          DrawerHeader(
            child: Image.asset('assets/book.png', 
            color:Colors.white),
            ),
          SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.only(left: 25),
          child: ListTile(
            leading: Icon(Icons.home,color: Colors.white,),
            title:Text('Home',
            style: TextStyle(color: Colors.white),),
          ),
        ),

         Padding(
          padding: const EdgeInsets.only(left: 25),
          child: ListTile(
            leading: Icon(Icons.info,color: Colors.white,),
            title:Text('About',
            style: TextStyle(color: Colors.white),),
          ),
        ),

         Spacer(), 

         Padding(
          padding: const EdgeInsets.only(left: 25),
          child: ListTile(
            leading: Icon(Icons.logout,color: Colors.white,),
            title:Text('Logout',
            style: TextStyle(color: Colors.white),),
          ),
        ),

        SizedBox(height: 25,)
        ],
      )
    ),

      bottomNavigationBar: MyBottomNavBar(
        onTabChange: (index) => navigateBottomBar(index),
      ),
      body: pages[selectedIndex],
    );
  }
}
