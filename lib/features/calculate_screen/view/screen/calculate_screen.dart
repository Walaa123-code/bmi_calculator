import 'package:bmi_calculator1/features/result_screen/view/screen/result_screen.dart';
import 'package:bmi_calculator1/features/button/widget/custom_elevated_button.dart';
import 'package:flutter/material.dart';

import '../../../choose_gender/view/screen/calculate_gender.dart';

class CalculateScreen extends StatelessWidget {
  const CalculateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading:  //Icon(Icons.arrow_back_ios, color: Color(0xff65b741),
        //
        IconButton(onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>  CalculateGender()),
          );

        }, icon: Icon(Icons.arrow_back_ios, color: Color(0xff65b741),)
        ),

        title: RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(

            children: [
              TextSpan(
                text: 'BMI ',
                style: TextStyle(
                    color: Color(0xffffb534),
                    fontWeight: FontWeight.w600,
                    fontSize: 30),
              ),
              TextSpan(
                text: 'Calculator',
                style: TextStyle(
                    color: Color(0xff65b741),
                    fontWeight: FontWeight.w600,
                    fontSize: 30),
              ),
            ],
          ),
        ),
        //  centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              "Please Modify the values",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: _valueCard(title: "Weight (kg)", value: "65"),
                ),
                const SizedBox(width: 30),
                Expanded(
                  child: _valueCard(title: "Age", value: "26"),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xfffbf6ee),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  const Text(
                    "Height (cm)",
                    style: TextStyle(color: Color(0xffACACAC), fontSize: 16),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "170",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xffce922a),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Slider(
                    value: 170,
                    min: 100,
                    max: 220,
                    activeColor: Color(0xffce922a),
                    onChanged: (value) {},
                  ),
                ],
              ),
            ),
            SizedBox(height: 100),
            SizedBox(
              width: double.infinity,
              height: 70,
              child: CustomElevatedButton(text: "Calculate", screen: ResultScreen(),)
            ),
          ],
        ),
      ),
    );
  }

  Widget _valueCard({required String title, required String value}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: Color(0xfffbf6ee),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(color: Color(0xffACACAC)),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xffce922a),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 15,
                  child: Icon(
                    Icons.remove,
                    color: Color(0xffce922a),
                  )),
              SizedBox(width: 30),
              CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 15,
                  child: Icon(
                    Icons.add,
                    color: Color(0xffce922a),
                  )),
            ],
          )
        ],
      ),
    );
  }
}
