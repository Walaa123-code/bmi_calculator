import 'package:flutter/material.dart';

class GridWidget extends StatelessWidget {

  String textGrid;
  String image;
  Color color;
  Color colorText;
  GridWidget({super.key, required this.textGrid, required this.image, required this.color, required this.colorText});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          spacing: 80,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(textGrid,style: TextStyle(
                color: colorText,
                fontSize: 28,
                fontWeight: FontWeight.w600
            ),),
            Image.asset(image,
              width: 115,
            ),
          ],
        ),
      ),
    );
  }
}