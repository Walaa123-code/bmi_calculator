import 'package:bmi_calculator1/features/calculate_screen/view/screen/calculate_screen.dart';
import 'package:flutter/material.dart';
import '../../../button/widget/custom_elevated_button.dart';
import '../widget/grid_widget.dart';


class CalculateGender extends StatefulWidget {
  const CalculateGender({super.key});

  @override
  State<CalculateGender> createState() => _CalculateGenderState();
}

class _CalculateGenderState extends State<CalculateGender> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
//       appBar: AppBar(
// toolbarHeight: 0,
//       ),
        body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'BMI ',
                          style: TextStyle(
                              color: Color(0xffFFB534),
                              fontWeight: FontWeight.w600,
                              fontSize: 30),
                        ),
                        Text(
                          'Calculator',
                          style: TextStyle(
                              color: Color(0xff65B741),
                              fontWeight: FontWeight.w600,
                              fontSize: 30),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Text(
                      'Please choose your gender',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff0A1207),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    GridWidget(
                      textGrid: 'Male',
                      image: 'assets/images/male.png',
                      color: Color(0xffF0F8EC),
                      colorText: Color(0xff519234),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    GridWidget(
                        textGrid: 'Female',
                        image: 'assets/images/female.png',
                        color: Color(0xffFBF6EE),
                        colorText: Color(0xffCE922A)),
                    SizedBox(
                      height: 150,
                    ),
                    CustomElevatedButton(text: 'Continue', screen: CalculateScreen(),),


                    // Container(
                    //    height: 60,
                    //    width: double.infinity,
                    //    decoration: BoxDecoration(
                    //      color: Color(0xff65B741),
                    //      borderRadius: BorderRadius.circular(20),
                    //    ),
                    //    child: Padding(
                    //      padding: const EdgeInsets.all(8.0),
                    //      child: Text(
                    //        textAlign: TextAlign.center,
                    //        'Continue',
                    //        style: TextStyle(
                    //            color: Colors.white,
                    //            fontSize: 28,
                    //            fontWeight: FontWeight.w600),
                    //      ),
                    //    ),
                    //  ),

                  ]
              ),
            )));
  }
}