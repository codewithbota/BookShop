import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:assignment_2/home_page.dart';


class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/book.png', height: 200),

            SizedBox(height: 20,),
        
            Text(
              'Read & Enjoy',
              style: GoogleFonts.merriweather(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10,),
        
             Text(
              'From timeless classics to the latest bestsellers, your next great read is just a tap away.',
              style: GoogleFonts.merriweather(
                color: Colors.grey,
                fontSize: 15,
              ),
              textAlign: TextAlign.center,
            ),
            
            SizedBox(height: 40,),
      
            GestureDetector(
              onTap: () => Navigator.push(context, 
              MaterialPageRoute(builder: (context)=>Homepage())),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(12)
                ),
                padding: EdgeInsets.all(25),
                child: Center(
                  child: Text('Buy Now',
                  style: TextStyle(color:Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
