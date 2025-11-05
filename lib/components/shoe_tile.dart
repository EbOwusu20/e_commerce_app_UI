import 'package:e_commerce_ui/Models/shoe.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ShoeTile extends StatelessWidget {
  Shoe shoe;
  void Function()? onTap;

  ShoeTile({super.key, required this.shoe, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 25),
      width: 280,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Show Image;
          ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(shoe.imagePath)),
          const SizedBox(height: 15),

          Text(
            shoe.description,
            style: TextStyle(color: Colors.grey[800]),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [Text(shoe.name), Text(shoe.price)],
                ),
              ),
              GestureDetector(
                onTap: onTap,
                child: Container(
                    margin: EdgeInsets.only(right: 5),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            bottomRight: Radius.circular(12))),
                    child: Icon(Icons.add)),
              )
            ],
          )
        ],
      ),
    );
  }
}
