import 'package:e_commerce_ui/pages/home_page.dart';
import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: ListView(
        children: [
          const SizedBox(
            height: 30,
          ),
          //  Nike Logo;
          Center(
            child: Image.asset(
              'lib/images/Nike logo.png',
              height: 240,
            ),
          ),
          const SizedBox(
            height: 15,
          ),

          // title;

          Center(
            child: Text(
              "Just Do it",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(
            height: 20,
          ),

          // subtitle;
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Brand New Sneakers and custom kicks made with premium quality",
              style: TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(
            height: 25,
          ),

          //  start now button;

          GestureDetector(
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (context) => HomePage())),
            child: Container(
              padding: EdgeInsets.all(25),
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
              decoration: BoxDecoration(
                  color: Colors.grey, borderRadius: BorderRadius.circular(15)),
              child: Center(
                child: Text(
                  'Shop Now',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
