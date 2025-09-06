import 'package:bmi_calculator1/features/calculate_screen/view/screen/calculate_screen.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
final  String text;
   CustomElevatedButton({super.key, required this.text, required this.screen});
Widget screen;
  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(
      style: ElevatedButton.styleFrom(
          padding: EdgeInsets.only(top: 19, bottom: 19, right: 107, left: 107),
          backgroundColor: Color(0xff65B741),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          )
      ),
      onPressed: (){
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>  screen));
      },
      child: Text(text,
        textAlign: TextAlign.center,
        style: TextStyle(

            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w600),),);
  }
}
